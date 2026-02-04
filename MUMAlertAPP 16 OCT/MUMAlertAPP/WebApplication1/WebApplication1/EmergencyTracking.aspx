<%@ Page Title="" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="EmergencyTracking.aspx.cs" Inherits="WebApplication1.WebForm16" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href='https://api.mapbox.com/mapbox-gl-js/v2.15.0/mapbox-gl.css' rel='stylesheet' />
    <script src='https://api.mapbox.com/mapbox-gl-js/v2.15.0/mapbox-gl.js'></script>
    
    <style>
        /* General Layout */
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f7f9; }
        .container { max-width: 1200px; margin: 30px auto; padding: 20px; background: white; border-radius: 12px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05); }
        h4 { color: #333; margin-bottom: 30px; }
        #map { height: 400px; width: 100%; border-radius: 8px; margin-bottom: 25px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }

        /* Progress Bar Styling */
        .progress-container { display: flex; justify-content: space-between; position: relative; margin-bottom: 50px; padding: 0 20px; }
        .progress-line { position: absolute; top: 30px; left: 50px; right: 50px; height: 3px; background: #ddd; z-index: 1; }
        .progress-step { flex: 1; text-align: center; position: relative; z-index: 2; }
        
        .progress-icon { 
            width: 60px; height: 60px; border-radius: 50%; background: #f0f0f0; border: 3px solid #ddd; 
            margin: 0 auto 10px; display: flex; align-items: center; justify-content: center; 
            font-size: 24px; color: #aaa; transition: all 0.3s;
        }

        .progress-step.completed .progress-icon { 
            background: #e2f4e8; border-color: #28a745; color: #28a745; 
        }
        .progress-step.current .progress-icon { 
            background: #d4e7ff; border-color: #007bff; color: #007bff; 
            animation: pulse 1.5s infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }

        .progress-step p { font-weight: 600; color: #555; margin-bottom: 0; }
        .progress-step small { display: block; color: #aaa; font-size: 0.85em; }

        /* Status Panel Styling */
        .status-panel { 
            background: linear-gradient(135deg, #7c4dff 0%, #448aff 100%); 
            padding: 25px; border-radius: 12px; color: white; margin-top: 20px; 
            display: flex; justify-content: space-between; align-items: center;
        }
        .status-panel h2 { margin: 0; font-size: 2.2em; }
        .status-panel span { font-size: 1.2em; font-weight: 300; }
        
        /* Loading/No Emergency State */
        #noEmergencyState { text-align: center; padding: 40px; border: 2px dashed #ddd; border-radius: 8px; margin-top: 30px; }
        .tracking-info-grid { 
            display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); 
            gap: 20px; margin-top: 20px; 
        }
        .info-card { background: #fff; padding: 15px; border-radius: 8px; box-shadow: 0 1px 4px rgba(0,0,0,0.05); }
        .info-card strong { display: block; color: #555; margin-bottom: 5px; }
        .info-card .value { font-size: 1.1em; font-weight: 600; color: #007bff; }

        /* GPS Status Badge */
        .gps-status {
            display: inline-block;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 0.9em;
            font-weight: 600;
            margin-bottom: 15px;
        }
        .gps-status.active { background: #d4edda; color: #155724; }
        .gps-status.waiting { background: #fff3cd; color: #856404; }
        .gps-status.error { background: #f8d7da; color: #721c24; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="container">
        <h4 style="color: #ff5757; display: flex; align-items: center;"><span style="font-size: 1.5em; margin-right: 10px;">🚨</span> Emergency Tracking</h4>
        <p>Emergency Response Progress</p>

        <div class="progress-container">
            <div class="progress-line"></div>
            <div id="step-Pending" class="progress-step current">
                <div class="progress-icon" style="background: #fdf2f2; border-color: #ff5757; color: #ff5757;">📞</div>
                <p>Emergency Triggered</p>
                <small id="time-Pending">-</small>
            </div>
            <div id="step-Accepted" class="progress-step">
                <div class="progress-icon">✅</div>
                <p>Provider Accepted</p>
                <small id="time-Accepted">-</small>
            </div>
            <div id="step-Dispatched" class="progress-step">
                <div class="progress-icon">🚑</div>
                <p>Ambulance Dispatched</p>
                <small id="time-Dispatched">-</small>
            </div>
            <div id="step-ArrivedAtPatient" class="progress-step">
                <div class="progress-icon">👤</div>
                <p>Arrived at Patient</p>
                <small id="time-ArrivedAtPatient">-</small>
            </div>
            <div id="step-ArrivedAtHospital" class="progress-step">
                <div class="progress-icon">🏥</div>
                <p>Arrived at Hospital</p>
                <small id="time-ArrivedAtHospital">-</small>
            </div>
        </div>

        <div class="status-panel">
            <div>
                <span>Current Status</span>
                <h2 id="currentStatusDisplay">Checking...</h2>
            </div>
            <div>
                <span>Emergency ID</span>
                <h2 id="emergencyIdDisplay">-</h2>
            </div>
        </div>

        <div style="margin-top: 30px;">
            <h4>🗺️ Live Tracking</h4>
            
            <!-- GPS Status Badge -->
            <div>
                <span id="gpsStatusBadge" class="gps-status waiting">📍 Detecting your location...</span>
            </div>

            <div id="map"></div>

            <div class="tracking-info-grid">
                <div class="info-card">
                    <strong>Patient Location (Current)</strong>
                    <div class="value" id="patientLocationDisplay">Detecting GPS...</div>
                </div>
                <div class="info-card">
                    <strong>Ambulance Location</strong>
                    <div class="value" id="ambulanceLocationDisplay">-</div>
                </div>
                <div class="info-card">
                    <strong>Distance to Patient (Approx.)</strong>
                    <div class="value" id="distanceToPatient">-</div>
                </div>
                <div class="info-card">
                    <strong>Provider ID</strong>
                    <div class="value" id="providerIdDisplay">-</div>
                </div>
            </div>
        </div>

        <div id="noEmergencyState" style="display:none;">
            <h2>No Active Emergency Found</h2>
            <p>Your current emergency has been completed or no new emergency was triggered.</p>
            <button class="btn btn-primary" onclick="window.location.reload();">Refresh Dashboard</button>
        </div>
        
        <asp:HiddenField ID="hfEmergencyData" runat="server" />
    </div>

<script>
   // Replace the entire <script> section in EmergencyTracking.aspx with this updated code

mapboxgl.accessToken = 'pk.eyJ1Ijoia2dvbW90c28yNyIsImEiOiJjbWgwaGFwdnEwZnJwZHRzODVpZGdzaGRwIn0.IB7ExC2X_RGhP-5-KxipOg';

let map;
let patientMarker = null;
let ambulanceMarker = null; // 🚑 NEW: Track ambulance marker
let hospitalMarker;
let statusPollingInterval;
let locationUpdateInterval;
let currentEmergencyId = null;
let watchId = null;

const hospitalLocation = [27.934457582696425, -32.98478989539888];
const STATUS_POLLING_INTERVAL = 5000;
const LOCATION_UPDATE_INTERVAL = 10000;

// --- 1. INITIAL SETUP ---
window.onload = function () {
    initializeMap();
    loadInitialEmergencyData();
};

function initializeMap() {
    map = new mapboxgl.Map({
        container: 'map',
        style: 'mapbox://styles/mapbox/streets-v12',
        center: hospitalLocation,
        zoom: 12
    });

    map.addControl(new mapboxgl.NavigationControl());

    hospitalMarker = new mapboxgl.Marker({ color: '#28a745' })
        .setLngLat(hospitalLocation)
        .setPopup(new mapboxgl.Popup().setHTML('<strong>🏥 Hospital</strong>'))
        .addTo(map);
}

function loadInitialEmergencyData() {
    const data = document.getElementById('<%= hfEmergencyData.ClientID %>').value;
    if (data && data.length > 0) {
        try {
            const emergency = JSON.parse(data);
            currentEmergencyId = emergency.EmergencyID;

            renderEmergency(emergency);
            startPolling();
            startGPSTracking();
        } catch (e) {
            console.error("Error parsing initial emergency data:", e);
            showNoEmergencyState();
        }
    } else {
        showNoEmergencyState();
    }
}

// --- 2. GPS TRACKING (AUTOMATIC DEVICE LOCATION) ---
function startGPSTracking() {
    if (!("geolocation" in navigator)) {
        updateGPSStatus('error', '❌ GPS not supported on this device');
        document.getElementById('patientLocationDisplay').textContent = 'GPS not supported';
        return;
    }

    updateGPSStatus('waiting', '📍 Requesting GPS permission...');

    navigator.geolocation.getCurrentPosition(
        function success(position) {
            const lat = position.coords.latitude;
            const lng = position.coords.longitude;

            updateGPSStatus('active', '✅ GPS Active - Tracking your location');
            updatePatientLocation(lat, lng);

            startContinuousGPSWatch();
        },
        function error(err) {
            handleGPSError(err);
        },
        {
            enableHighAccuracy: true,
            timeout: 10000,
            maximumAge: 0
        }
    );
}

function startContinuousGPSWatch() {
    if (watchId) {
        navigator.geolocation.clearWatch(watchId);
    }

    watchId = navigator.geolocation.watchPosition(
        function success(position) {
            const lat = position.coords.latitude;
            const lng = position.coords.longitude;
            const accuracy = position.coords.accuracy;

            updateGPSStatus('active', `✅ GPS Active (±${Math.round(accuracy)}m accuracy)`);
            updatePatientLocationOnMap(lat, lng);
        },
        function error(err) {
            handleGPSError(err);
        },
        {
            enableHighAccuracy: true,
            timeout: 5000,
            maximumAge: 0
        }
    );

    if (locationUpdateInterval) {
        clearInterval(locationUpdateInterval);
    }
    locationUpdateInterval = setInterval(sendCurrentLocationToServer, LOCATION_UPDATE_INTERVAL);
}

function sendCurrentLocationToServer() {
    if (!currentEmergencyId) {
        clearInterval(locationUpdateInterval);
        return;
    }

    navigator.geolocation.getCurrentPosition(
        function success(position) {
            const lat = position.coords.latitude;
            const lng = position.coords.longitude;
            sendLiveLocation(lat, lng);
        },
        function error(err) {
            console.warn('Could not get location for server update:', err.message);
        },
        {
            enableHighAccuracy: true,
            timeout: 5000,
            maximumAge: 0
        }
    );
}

function handleGPSError(err) {
    let errorMessage = '';

    switch (err.code) {
        case err.PERMISSION_DENIED:
            errorMessage = '❌ GPS Permission Denied - Please enable location access';
            break;
        case err.POSITION_UNAVAILABLE:
            errorMessage = '⚠️ GPS Position Unavailable - Check device settings';
            break;
        case err.TIMEOUT:
            errorMessage = '⏱️ GPS Timeout - Retrying...';
            setTimeout(startGPSTracking, 3000);
            break;
        default:
            errorMessage = '❌ GPS Error - ' + err.message;
    }

    updateGPSStatus('error', errorMessage);
    document.getElementById('patientLocationDisplay').textContent = 'GPS Error';
}

function updateGPSStatus(status, message) {
    const badge = document.getElementById('gpsStatusBadge');
    badge.className = `gps-status ${status}`;
    badge.textContent = message;
}

function updatePatientLocationOnMap(lat, lng) {
    const patientLngLat = [lng, lat];

    if (patientMarker) {
        patientMarker.setLngLat(patientLngLat);
    } else {
        patientMarker = new mapboxgl.Marker({ color: '#007bff' })
            .setLngLat(patientLngLat)
            .setPopup(new mapboxgl.Popup().setHTML('<strong>👤 Your Live Location</strong>'))
            .addTo(map);
    }

    document.getElementById('patientLocationDisplay').textContent = `Lat: ${lat.toFixed(6)}, Lng: ${lng.toFixed(6)}`;
    fitMapBounds();
}

function updatePatientLocation(lat, lng) {
    updatePatientLocationOnMap(lat, lng);
    sendLiveLocation(lat, lng);
}

function sendLiveLocation(lat, lng) {
    if (!currentEmergencyId) return;

    fetch('EmergencyTracking.aspx/UpdatePatientLocation', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ emergencyId: currentEmergencyId, latitude: lat, longitude: lng })
    })
        .then(response => response.json())
        .then(data => {
            if (!data.d) {
                console.error("Server failed to update patient location.");
            }
        })
        .catch(error => {
            console.error('Error sending location update:', error);
        });
}

// --- 3. AMBULANCE LOCATION TRACKING (NEW) ---
function updateAmbulanceLocationOnMap(lat, lng) {
    if (!lat || !lng || isNaN(lat) || isNaN(lng)) {
        // No valid ambulance location
        document.getElementById('ambulanceLocationDisplay').textContent = 'Not dispatched yet';
        return;
    }

    const ambulanceLngLat = [lng, lat];

    if (ambulanceMarker) {
        // Update existing marker
        ambulanceMarker.setLngLat(ambulanceLngLat);
    } else {
        // Create new red marker for ambulance
        ambulanceMarker = new mapboxgl.Marker({ color: '#dc3545' })
            .setLngLat(ambulanceLngLat)
            .setPopup(new mapboxgl.Popup().setHTML('<strong>🚑 Ambulance Location</strong>'))
            .addTo(map);
    }

    // Update display
    document.getElementById('ambulanceLocationDisplay').textContent = `Lat: ${lat.toFixed(6)}, Lng: ${lng.toFixed(6)}`;

    // Calculate distance to patient if patient marker exists
    if (patientMarker) {
        const patientLngLat = patientMarker.getLngLat();
        const distance = calculateDistance(lat, lng, patientLngLat.lat, patientLngLat.lng);
        document.getElementById('distanceToPatient').textContent = `${distance} km`;
    }

    fitMapBounds();
}

function calculateDistance(lat1, lng1, lat2, lng2) {
    // Haversine formula
    const R = 6371; // Earth's radius in km
    const dLat = (lat2 - lat1) * Math.PI / 180;
    const dLng = (lng2 - lng1) * Math.PI / 180;
    
    const a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
              Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) *
              Math.sin(dLng / 2) * Math.sin(dLng / 2);
    
    const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
    const distance = R * c;
    
    return distance.toFixed(2);
}

// --- 4. POLLING FOR STATUS UPDATES ---
function startPolling() {
    if (statusPollingInterval) {
        clearInterval(statusPollingInterval);
    }
    statusPollingInterval = setInterval(pollEmergencyStatus, STATUS_POLLING_INTERVAL);
}

function pollEmergencyStatus() {
    if (!currentEmergencyId) {
        clearInterval(statusPollingInterval);
        showNoEmergencyState();
        return;
    }

    fetch('EmergencyTracking.aspx/GetEmergencyStatus', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ emergencyId: currentEmergencyId })
    })
        .then(response => response.json())
        .then(data => {
            if (data.d) {
                const emergency = JSON.parse(data.d);
                renderEmergency(emergency);

                if (emergency.Status === 'ArrivedAtHospital') {
                    clearInterval(statusPollingInterval);
                    clearInterval(locationUpdateInterval);
                    if (watchId) {
                        navigator.geolocation.clearWatch(watchId);
                    }
                    updateGPSStatus('active', '✅ Emergency Complete - GPS Tracking Stopped');
                    document.getElementById('currentStatusDisplay').textContent = 'Service Complete';
                }
            } else {
                clearInterval(statusPollingInterval);
                clearInterval(locationUpdateInterval);
                if (watchId) {
                    navigator.geolocation.clearWatch(watchId);
                }
                showNoEmergencyState();
            }
        })
        .catch(error => {
            console.error('Error fetching status update:', error);
        });
}

// --- 5. RENDER EMERGENCY DATA ---
function renderEmergency(emergency) {
    document.getElementById('emergencyIdDisplay').textContent = emergency.EmergencyID;
    document.getElementById('currentStatusDisplay').textContent = emergency.Status;
    document.getElementById('providerIdDisplay').textContent = emergency.AssignedProviderID || 'Waiting...';
    
    updateProgressBar(emergency);

    // 🚑 UPDATE AMBULANCE LOCATION FROM DATABASE
    const ambLat = parseFloat(emergency.AmbulanceLatitude);
    const ambLng = parseFloat(emergency.AmbulanceLongitude);
    
    if (!isNaN(ambLat) && !isNaN(ambLng)) {
        updateAmbulanceLocationOnMap(ambLat, ambLng);
    } else {
        document.getElementById('ambulanceLocationDisplay').textContent = 'Not dispatched yet';
        document.getElementById('distanceToPatient').textContent = 'N/A';
    }

    // Only update patient marker from server if we don't have a live GPS marker yet
    if (!patientMarker) {
        const patientLat = parseFloat(emergency.PatientLatitude);
        const patientLng = parseFloat(emergency.PatientLongitude);

        if (!isNaN(patientLat) && !isNaN(patientLng)) {
            updatePatientLocationOnMap(patientLat, patientLng);
        }
    }
}

function fitMapBounds() {
    const bounds = new mapboxgl.LngLatBounds();
    let hasMarkers = false;

    if (patientMarker) {
        bounds.extend(patientMarker.getLngLat());
        hasMarkers = true;
    }

    if (ambulanceMarker) {
        bounds.extend(ambulanceMarker.getLngLat());
        hasMarkers = true;
    }

    if (hasMarkers && hospitalMarker) {
        bounds.extend(hospitalMarker.getLngLat());
    }

    if (hasMarkers) {
        map.fitBounds(bounds, { padding: 80, duration: 1000 });
    } else {
        map.flyTo({ center: hospitalLocation, zoom: 12, duration: 0 });
    }
}

function updateProgressBar(emergency) {
    const steps = [
        { id: "Pending", time: emergency.TriggeredAt },
        { id: "Accepted", time: emergency.AcceptedAt },
        { id: "Dispatched", time: emergency.DispatchedAt },
        { id: "ArrivedAtPatient", time: emergency.ArrivedAtPatientAt },
        { id: "ArrivedAtHospital", time: emergency.ArrivedAtHospitalAt }
    ];

    const currentStatusIndex = steps.findIndex(step => step.id === emergency.Status);

    steps.forEach((step, index) => {
        const el = document.getElementById(`step-${step.id}`);
        const timeEl = document.getElementById(`time-${step.id}`);
        el.classList.remove("completed", "current");

        if (index < currentStatusIndex) {
            el.classList.add("completed");
        } else if (index === currentStatusIndex) {
            el.classList.add("current");
        }

        if (step.time) {
            const date = new Date(step.time);
            if (!isNaN(date)) {
                timeEl.textContent = `${date.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })}`;
            } else {
                timeEl.textContent = '-';
            }
        } else {
            timeEl.textContent = '-';
        }
    });
}

function showNoEmergencyState() {
    document.querySelector('.progress-container').style.display = 'none';
    document.querySelector('.status-panel').style.display = 'none';
    document.getElementById('map').style.display = 'none';
    document.querySelector('.tracking-info-grid').style.display = 'none';
    document.getElementById('noEmergencyState').style.display = 'block';
}

window.addEventListener('beforeunload', function () {
    if (statusPollingInterval) {
        clearInterval(statusPollingInterval);
    }
    if (locationUpdateInterval) {
        clearInterval(locationUpdateInterval);
    }
    if (watchId) {
        navigator.geolocation.clearWatch(watchId);
    }
});
</script>
</asp:Content>