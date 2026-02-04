<%@ Page Title="" Language="C#" MasterPageFile="~/Provider.Master" AutoEventWireup="true" CodeBehind="ProviderDashboard.aspx.cs" Inherits="WebApplication1.WebForm17" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href='https://api.mapbox.com/mapbox-gl-js/v2.15.0/mapbox-gl.css' rel='stylesheet' />
    <script src='https://api.mapbox.com/mapbox-gl-js/v2.15.0/mapbox-gl.js'></script>
    <style>
        /* Purple Theme Variables */
        :root {
            --purple-primary: #7c3aed;
            --purple-dark: #5b21b6;
            --purple-light: #a78bfa;
            --purple-lighter: #ddd6fe;
            --purple-lightest: #f5f3ff;
            --gradient-purple: linear-gradient(135deg, #7c3aed 0%, #a78bfa 100%);
        }

        /* Header Styling */
        .dashboard-header {
            background: var(--gradient-purple);
            color: white;
            padding: 2rem;
            border-radius: 12px;
            margin-bottom: 2rem;
            box-shadow: 0 4px 20px rgba(124, 58, 237, 0.3);
        }

        .dashboard-header h4 {
            margin: 0;
            font-size: 1.8rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .dashboard-header p {
            margin: 0.5rem 0 0 0;
            opacity: 0.95;
            font-size: 1rem;
        }

        /* Map Container */
        #map { 
            height: 500px; 
            width: 100%; 
            margin-bottom: 25px; 
            border-radius: 12px; 
            box-shadow: 0 4px 20px rgba(124, 58, 237, 0.2);
            border: 3px solid var(--purple-lighter);
        }
        
        /* Location Panel */
        .location-panel {
            background: linear-gradient(to bottom right, #ffffff, var(--purple-lightest));
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 4px 20px rgba(124, 58, 237, 0.15);
            border: 2px solid var(--purple-lighter);
        }

        .location-panel h5 {
            color: var(--purple-dark);
            margin-bottom: 20px;
            font-size: 1.3rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .location-input { 
            display: flex;
            gap: 12px;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .location-input input { 
            flex: 1;
            min-width: 150px;
            border: 2px solid var(--purple-lighter);
            border-radius: 8px;
            padding: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .location-input input:focus {
            outline: none;
            border-color: var(--purple-primary);
            box-shadow: 0 0 0 3px rgba(124, 58, 237, 0.1);
        }
        
        .location-input button {
            white-space: nowrap;
            border-radius: 8px;
            padding: 12px 20px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
        }

        .btn-primary {
            background: var(--purple-primary);
            color: white;
        }

        .btn-primary:hover {
            background: var(--purple-dark);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(124, 58, 237, 0.4);
        }

        .btn-secondary {
            background: var(--purple-light);
            color: white;
        }

        .btn-secondary:hover {
            background: var(--purple-primary);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(124, 58, 237, 0.4);
        }
        
        /* Tracking Info */
        .tracking-info {
            background: var(--purple-lightest);
            padding: 18px;
            border-radius: 8px;
            margin-top: 18px;
            border-left: 4px solid var(--purple-primary);
        }

        .tracking-info strong {
            color: var(--purple-dark);
        }
        
        /* Emergency Grid */
        .emergency-grid {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(124, 58, 237, 0.15);
            border: 2px solid var(--purple-lighter);
        }

        .emergency-grid h5 {
            color: var(--purple-dark);
            margin-bottom: 20px;
            font-size: 1.3rem;
        }

        .emergency-grid .table {
            background: white;
            border-radius: 8px;
            overflow: hidden;
            margin-bottom: 0;
        }

        .emergency-grid .table thead {
            background: var(--gradient-purple);
            color: white;
        }

        .emergency-grid .table thead th {
            border: none;
            padding: 15px;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 0.5px;
        }

        .emergency-grid .table tbody tr {
            transition: all 0.3s ease;
            border-bottom: 1px solid var(--purple-lighter);
        }

        .emergency-grid .table tbody tr:hover {
            background: var(--purple-lightest);
            transform: scale(1.01);
        }

        .emergency-grid .table tbody td {
            padding: 15px;
            vertical-align: middle;
        }
        
        /* Status Badges */
        .status-badge {
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            display: inline-block;
        }
        
        .status-Pending { 
            background: linear-gradient(135deg, #fef3c7, #fde68a);
            color: #92400e;
            box-shadow: 0 2px 8px rgba(251, 191, 36, 0.3);
        }

        .status-Accepted { 
            background: linear-gradient(135deg, #dbeafe, #bfdbfe);
            color: #1e40af;
            box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);
        }

        .status-Dispatched { 
            background: linear-gradient(135deg, #ddd6fe, #c4b5fd);
            color: #5b21b6;
            box-shadow: 0 2px 8px rgba(124, 58, 237, 0.3);
        }

        .status-ArrivedAtPatient { 
            background: linear-gradient(135deg, #d1fae5, #a7f3d0);
            color: #065f46;
            box-shadow: 0 2px 8px rgba(16, 185, 129, 0.3);
        }

        .status-ArrivedAtHospital { 
            background: linear-gradient(135deg, #e5e7eb, #d1d5db);
            color: #374151;
            box-shadow: 0 2px 8px rgba(107, 114, 128, 0.3);
        }

        /* Action Buttons */
        .btn-success {
            background: linear-gradient(135deg, #10b981, #059669);
            border: none;
            color: white;
            font-weight: 600;
        }

        .btn-success:hover {
            background: linear-gradient(135deg, #059669, #047857);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.4);
        }

        .btn-warning {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            border: none;
            color: white;
            font-weight: 600;
        }

        .btn-warning:hover {
            background: linear-gradient(135deg, #d97706, #b45309);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.4);
        }

        .btn-info {
            background: linear-gradient(135deg, #3b82f6, #2563eb);
            border: none;
            color: white;
            font-weight: 600;
        }

        .btn-info:hover {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(59, 130, 246, 0.4);
        }

        .btn-danger {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            border: none;
            color: white;
            font-weight: 600;
        }

        .btn-danger:hover {
            background: linear-gradient(135deg, #dc2626, #b91c1c);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.4);
        }

        .btn-track {
            background: var(--gradient-purple);
            border: none;
            color: white;
            font-weight: 600;
        }

        .btn-track:hover {
            background: linear-gradient(135deg, #5b21b6, #7c3aed);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(124, 58, 237, 0.4);
        }

        .btn-sm {
            padding: 8px 16px;
            font-size: 0.875rem;
            border-radius: 6px;
            transition: all 0.3s ease;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: var(--purple-dark);
        }

        .empty-state-icon {
            font-size: 4em;
            margin-bottom: 20px;
            animation: pulse 2s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }

        .empty-state h5 {
            color: var(--purple-dark);
            font-size: 1.5rem;
            margin-bottom: 10px;
            font-weight: 600;
        }

        .empty-state p {
            color: #6b7280;
            font-size: 1rem;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .location-input {
                flex-direction: column;
            }

            .location-input input,
            .location-input button {
                width: 100%;
            }

            #map {
                height: 350px;
            }

            .dashboard-header h4 {
                font-size: 1.5rem;
            }
        }

        /* Animation for cards */
        .location-panel, .emergency-grid {
            animation: fadeInUp 0.6s ease-out;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

         .dashboard-header {
        background: var(--gradient-purple);
        color: white;
        padding: 2rem;
        border-radius: 12px;
        margin-bottom: 2rem;
        box-shadow: 0 4px 20px rgba(124, 58, 237, 0.3);
        position: relative;
    }

    .header-content {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 1rem;
    }

    .header-text h4 {
        margin: 0;
        font-size: 1.8rem;
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .header-text p {
        margin: 0.5rem 0 0 0;
        opacity: 0.95;
        font-size: 1rem;
    }

    /* Logout Button Styling */
    .logout-btn {
        background: rgba(255, 255, 255, 0.2);
        color: white;
        border: 2px solid rgba(255, 255, 255, 0.3);
        padding: 12px 24px;
        border-radius: 8px;
        font-weight: 600;
        font-size: 1rem;
        cursor: pointer;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        gap: 8px;
        text-decoration: none;
        backdrop-filter: blur(10px);
    }

    .logout-btn:hover {
        background: rgba(255, 255, 255, 0.3);
        border-color: rgba(255, 255, 255, 0.5);
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        color: white;
        text-decoration: none;
    }

    .logout-btn:active {
        transform: translateY(0);
    }

    .logout-icon {
        font-size: 1.2rem;
        transition: transform 0.3s ease;
    }

    .logout-btn:hover .logout-icon {
        transform: translateX(3px);
    }

    /* Responsive adjustments */
    @media (max-width: 768px) {
        .header-content {
            flex-direction: column;
            align-items: flex-start;
        }

        .logout-btn {
            width: 100%;
            justify-content: center;
        }

        .header-text h4 {
            font-size: 1.5rem;
        }
    }

    /* User info section (optional) */
    .user-info {
        display: flex;
        flex-direction: column;
        align-items: flex-end;
        gap: 0.5rem;
    }

    .user-name {
        font-size: 0.9rem;
        opacity: 0.9;
        font-weight: 500;
    }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true" />
    <!-- Dashboard Header -->
    <div class="dashboard-header">
    <div class="header-content">
        <div class="header-text">
            <div>
                <h4>🚑 Emergency Response Dashboard</h4>
                <p>Monitor and manage emergency requests in real-time</p>
            </div>
        </div>
        
        <div class="user-info">
            <span class="user-name">
                👤 <asp:Label ID="lblProviderName" runat="server" Text="" />
            </span>
            <a href="Default.aspx" class="logout-btn" onclick="return confirmLogout();">
                <span>Logout</span>
                <span class="logout-icon">→</span>
            </a>
        </div>
    </div>
</div>
    <!-- Map Container -->
    <div id="map"></div>
    
    <!-- Provider Location Panel -->
    <div class="location-panel">
        <h5>📍 Update Ambulance Location</h5>
        <div class="location-input">
            <input type="number" id="txtProviderLat" placeholder="Latitude" step="0.000001" class="form-control" />
            <input type="number" id="txtProviderLng" placeholder="Longitude" step="0.000001" class="form-control" />
            <button type="button" id="btnUpdateLocation" class="btn btn-primary">
                📍 Update Location
            </button>
            
        </div>
        
        <div class="tracking-info" id="trackingInfo" style="display:none;">
            <strong>Currently Tracking:</strong> Emergency #<span id="currentEmergencyId">-</span><br>
            <strong>Patient Location:</strong> <span id="patientLocationDisplay">-</span><br>
            <strong>Distance to Patient:</strong> <span id="distanceDisplay">-</span>
        </div>
    </div>

    <!-- Emergency Grid -->
    <div class="emergency-grid">
        <h5>📋 Active Emergency Requests</h5>
        <asp:GridView ID="gvEmergencies" runat="server" AutoGenerateColumns="False" CssClass="table table-hover"
            OnRowCommand="gvEmergencies_RowCommand" OnRowDataBound="gvEmergencies_RowDataBound">
            <Columns>
                <asp:BoundField DataField="EmergencyID" HeaderText="Emergency ID" />
                
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <span class='status-badge status-<%# Eval("Status") %>'>
                            <%# Eval("Status") %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:BoundField DataField="Notes" HeaderText="Notes" />
                
                <asp:TemplateField HeaderText="Patient Location">
                    <ItemTemplate>
                        <small>
                            Lat: <%# Eval("PatientLatitude") != DBNull.Value ? Convert.ToDouble(Eval("PatientLatitude")).ToString("F6") : "N/A" %><br>
                            Lng: <%# Eval("PatientLongitude") != DBNull.Value ? Convert.ToDouble(Eval("PatientLongitude")).ToString("F6") : "N/A" %>
                        </small>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <div style="display: flex; gap: 5px; flex-wrap: wrap;">
                            <asp:Button ID="btnAccept" runat="server" Text="✓ Accept" 
                                CommandName="Accept" CommandArgument='<%# Eval("EmergencyID") %>' 
                                CssClass="btn btn-success btn-sm" />
                            
                            <asp:Button ID="btnDispatch" runat="server" Text="🚑 Dispatch" 
                                CommandName="Dispatch" CommandArgument='<%# Eval("EmergencyID") %>' 
                                CssClass="btn btn-warning btn-sm" Visible="false" />
                            
                            <asp:Button ID="btnArrivePatient" runat="server" Text="👤 At Patient" 
                                CommandName="ArrivePatient" CommandArgument='<%# Eval("EmergencyID") %>' 
                                CssClass="btn btn-info btn-sm" Visible="false" />
                            
                            <asp:Button ID="btnArriveHospital" runat="server" Text="🏥 At Hospital" 
                                CommandName="ArriveHospital" CommandArgument='<%# Eval("EmergencyID") %>' 
                                CssClass="btn btn-danger btn-sm" Visible="false" />
                            
                            <button type="button" class="btn btn-sm btn-track" 
                                data-emergency-id='<%# Eval("EmergencyID") %>'
                                data-patient-lat='<%# Eval("PatientLatitude") %>'
                                data-patient-lng='<%# Eval("PatientLongitude") %>'>
                                🗺️ Track
                            </button>
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <EmptyDataTemplate>
                <div class="empty-state">
                    <div class="empty-state-icon">✅</div>
                    <h5>No Active Emergencies</h5>
                    <p>All emergency requests have been completed. Great job!</p>
                </div>
            </EmptyDataTemplate>
        </asp:GridView>
    </div>

    <script>
// REPLACE THE ENTIRE <script> SECTION IN YOUR ProviderDashboard.aspx WITH THIS CODE

mapboxgl.accessToken = 'pk.eyJ1Ijoia2dvbW90c28yNyIsImEiOiJjbWgwaGFwdnEwZnJwZHRzODVpZGdzaGRwIn0.IB7ExC2X_RGhP-5-KxipOg';

let map;
let ambulanceMarker;
let patientMarker;
let hospitalMarker;
let currentEmergencyId = null;
let autoRefreshInterval;

const hospitalLocation = [27.934457582696425, -32.98478989539888];

// ============================================================================
// INITIALIZATION
// ============================================================================

window.onload = function () {
    initializeMap();
    initializeAmbulanceAtHospital();
    initializeTrackButtons();
    setupEventListeners();
    startAutoRefresh();
};

function initializeMap() {
    map = new mapboxgl.Map({
        container: 'map',
        style: 'mapbox://styles/mapbox/streets-v12',
        center: hospitalLocation,
        zoom: 12
    });

    map.addControl(new mapboxgl.NavigationControl());

    // Add Hospital Marker
    hospitalMarker = new mapboxgl.Marker({ color: '#28a745' })
        .setLngLat(hospitalLocation)
        .setPopup(new mapboxgl.Popup().setHTML('<strong>🏥 Hospital</strong>'))
        .addTo(map);
}

// ============================================================================
// INITIALIZE AMBULANCE AT HOSPITAL
// ============================================================================

function initializeAmbulanceAtHospital() {
    // Create draggable ambulance marker at hospital location
    ambulanceMarker = new mapboxgl.Marker({ 
        color: '#dc3545',
        draggable: true  // Make it draggable
    })
    .setLngLat(hospitalLocation)
    .setPopup(new mapboxgl.Popup().setHTML('<strong>🚑 Ambulance (Drag to move)</strong>'))
    .addTo(map);

    // Update input fields with hospital location
    document.getElementById('txtProviderLat').value = hospitalLocation[1].toFixed(6);
    document.getElementById('txtProviderLng').value = hospitalLocation[0].toFixed(6);

    // Add drag event listeners
    ambulanceMarker.on('dragstart', function() {
        console.log('Ambulance marker drag started');
    });

    ambulanceMarker.on('drag', function() {
        const lngLat = ambulanceMarker.getLngLat();
        // Update input fields in real-time while dragging
        document.getElementById('txtProviderLat').value = lngLat.lat.toFixed(6);
        document.getElementById('txtProviderLng').value = lngLat.lng.toFixed(6);
    });

    ambulanceMarker.on('dragend', function() {
        const lngLat = ambulanceMarker.getLngLat();
        console.log('Ambulance marker dropped at:', lngLat);
        
        // Update input fields
        document.getElementById('txtProviderLat').value = lngLat.lat.toFixed(6);
        document.getElementById('txtProviderLng').value = lngLat.lng.toFixed(6);

        // Auto-save if tracking an emergency
        if (currentEmergencyId) {
            if (confirm('Save this new ambulance location?')) {
                updateAmbulanceLocationInDB(currentEmergencyId, lngLat.lat, lngLat.lng);
            }
        } else {
            // Show message to select emergency first
            const shouldSave = confirm('Ambulance location updated on map.\n\nTo save this location, please:\n1. Select an emergency by clicking "Track" button\n2. Then drag the ambulance marker or click "Update Location"\n\nWould you like to keep this position for now?');
            
            if (!shouldSave) {
                // Reset to hospital
                ambulanceMarker.setLngLat(hospitalLocation);
                document.getElementById('txtProviderLat').value = hospitalLocation[1].toFixed(6);
                document.getElementById('txtProviderLng').value = hospitalLocation[0].toFixed(6);
            }
        }

        // Recalculate distance if patient marker exists
        if (patientMarker) {
            const patientLngLat = patientMarker.getLngLat();
            const distance = calculateDistance(lngLat.lat, lngLat.lng, patientLngLat.lat, patientLngLat.lng);
            document.getElementById('distanceDisplay').textContent = distance + ' km';
        }
    });
}

// ============================================================================
// EVENT LISTENERS SETUP
// ============================================================================

function setupEventListeners() {
    // Get Current Location Button
    document.getElementById('btnGetCurrentLocation').addEventListener('click', getCurrentLocation);

    // Update Location Button
    document.getElementById('btnUpdateLocation').addEventListener('click', updateAmbulanceLocation);
}

function initializeTrackButtons() {
    document.querySelectorAll('.btn-track').forEach(btn => {
        btn.addEventListener('click', function () {
            const emergencyId = this.getAttribute('data-emergency-id');
            const patientLat = parseFloat(this.getAttribute('data-patient-lat'));
            const patientLng = parseFloat(this.getAttribute('data-patient-lng'));

            trackEmergency(emergencyId, patientLat, patientLng);
        });
    });
}

// ============================================================================
// GEOLOCATION - GET CURRENT LOCATION
// ============================================================================

function getCurrentLocation() {
    const btn = document.getElementById('btnGetCurrentLocation');
    
    if (!navigator.geolocation) {
        alert('Geolocation is not supported by this browser.');
        return;
    }

    // Disable button and show loading state
    btn.disabled = true;
    btn.textContent = '📍 Getting location...';

    navigator.geolocation.getCurrentPosition(
        function success(position) {
            const lat = position.coords.latitude;
            const lng = position.coords.longitude;
            const accuracy = position.coords.accuracy;

            // Update input fields
            document.getElementById('txtProviderLat').value = lat.toFixed(6);
            document.getElementById('txtProviderLng').value = lng.toFixed(6);

            // Reset button
            btn.disabled = false;
            btn.textContent = '🎯 Get My Location';

            // Update ambulance marker position
            ambulanceMarker.setLngLat([lng, lat]);
            map.flyTo({ center: [lng, lat], zoom: 14, duration: 1500 });

            // Show success message
            const message = `Location obtained successfully!\n\nAccuracy: ±${Math.round(accuracy)} meters\n\n` + 
                          (currentEmergencyId ? 'Click "Update Location" to save.' : 'Select an emergency to track, then click "Update Location" to save.');
            alert(message);
        },
        function error(err) {
            let errorMessage = '';
            
            switch (err.code) {
                case err.PERMISSION_DENIED:
                    errorMessage = 'Location permission denied. Please enable location access in your browser settings.';
                    break;
                case err.POSITION_UNAVAILABLE:
                    errorMessage = 'Location information is unavailable. Please check your device settings.';
                    break;
                case err.TIMEOUT:
                    errorMessage = 'Location request timed out. Please try again.';
                    break;
                default:
                    errorMessage = 'An unknown error occurred while getting location.';
                    break;
            }

            console.error('Geolocation error:', err);
            alert(errorMessage);

            // Reset button
            btn.disabled = false;
            btn.textContent = '🎯 Get My Location';
        },
        {
            enableHighAccuracy: true,
            timeout: 10000,
            maximumAge: 0
        }
    );
}

// ============================================================================
// UPDATE AMBULANCE LOCATION
// ============================================================================

function updateAmbulanceLocation() {
    const lat = parseFloat(document.getElementById('txtProviderLat').value);
    const lng = parseFloat(document.getElementById('txtProviderLng').value);

    // Validate inputs
    if (!lat || !lng || isNaN(lat) || isNaN(lng)) {
        alert('Please enter valid coordinates or get your current location first.');
        return;
    }

    // Validate latitude range
    if (lat < -90 || lat > 90) {
        alert('Latitude must be between -90 and 90 degrees.');
        return;
    }

    // Validate longitude range
    if (lng < -180 || lng > 180) {
        alert('Longitude must be between -180 and 180 degrees.');
        return;
    }

    // Check if emergency is selected
    if (!currentEmergencyId) {
        alert('Please select an emergency to track first.\n\nClick the "Track" button next to an emergency in the table below.');
        return;
    }

    // Update ambulance marker on map
    ambulanceMarker.setLngLat([lng, lat]);
    map.flyTo({ center: [lng, lat], zoom: 14, duration: 1500 });

    // Update database via AJAX
    updateAmbulanceLocationInDB(currentEmergencyId, lat, lng);

    // Recalculate distance if patient marker exists
    if (patientMarker) {
        const patientLngLat = patientMarker.getLngLat();
        const distance = calculateDistance(lat, lng, patientLngLat.lat, patientLngLat.lng);
        document.getElementById('distanceDisplay').textContent = distance + ' km';
    }

    // Fit bounds to show all markers
    fitMapBounds();
}

function updateAmbulanceLocationInDB(emergencyId, lat, lng) {
    const btn = document.getElementById('btnUpdateLocation');
    const originalText = btn.textContent;
    
    // Show loading state
    btn.disabled = true;
    btn.textContent = '⏳ Updating...';

    // Use PageMethods
    PageMethods.UpdateAmbulanceLocation(
        emergencyId, 
        lat, 
        lng,
        // Success callback
        function(result) {
            console.log('Ambulance location updated successfully', result);

            // Show success feedback
            btn.textContent = '✓ Location Updated!';
            btn.classList.add('btn-success');
            btn.classList.remove('btn-primary');
            btn.disabled = false;

            // Reset button after 2 seconds
            setTimeout(() => {
                btn.textContent = originalText;
                btn.classList.remove('btn-success');
                btn.classList.add('btn-primary');
            }, 2000);
        },
        // Error callback
        function(error) {
            console.error('Error updating ambulance location:', error);
            
            // Show error feedback
            btn.textContent = '✗ Update Failed';
            btn.classList.add('btn-danger');
            btn.classList.remove('btn-primary');
            btn.disabled = false;

            let errorMsg = 'Unknown error';
            if (error && error.get_message) {
                errorMsg = error.get_message();
            } else if (error && error.message) {
                errorMsg = error.message;
            }

            alert('Error updating ambulance location. Please try again.\n\nError: ' + errorMsg);

            // Reset button after 3 seconds
            setTimeout(() => {
                btn.textContent = originalText;
                btn.classList.remove('btn-danger');
                btn.classList.add('btn-primary');
            }, 3000);
        }
    );
}

// ============================================================================
// TRACK EMERGENCY
// ============================================================================

function trackEmergency(emergencyId, patientLat, patientLng) {
    currentEmergencyId = emergencyId;

    // Show tracking info panel
    document.getElementById('trackingInfo').style.display = 'block';
    document.getElementById('currentEmergencyId').textContent = emergencyId;

    // Fetch current ambulance location from database for this emergency
    PageMethods.GetEmergencyStatus(
        emergencyId,
        function(result) {
            if (result) {
                const emergency = JSON.parse(result);
                console.log('Loaded emergency data:', emergency);

                // Update ambulance location from database if exists
                if (emergency.AmbulanceLatitude && emergency.AmbulanceLongitude) {
                    const ambLat = emergency.AmbulanceLatitude;
                    const ambLng = emergency.AmbulanceLongitude;

                    // Update input fields with saved ambulance location
                    document.getElementById('txtProviderLat').value = ambLat.toFixed(6);
                    document.getElementById('txtProviderLng').value = ambLng.toFixed(6);

                    // Update ambulance marker to saved position
                    ambulanceMarker.setLngLat([ambLng, ambLat]);

                    console.log('Ambulance restored to saved location:', ambLat, ambLng);
                } else {
                    // No saved location, keep at hospital
                    console.log('No saved ambulance location, keeping at hospital');
                }

                // Update patient location
                if (emergency.PatientLatitude && emergency.PatientLongitude) {
                    patientLat = emergency.PatientLatitude;
                    patientLng = emergency.PatientLongitude;

                    // Update patient location display
                    document.getElementById('patientLocationDisplay').textContent =
                        `Lat: ${patientLat.toFixed(6)}, Lng: ${patientLng.toFixed(6)}`;

                    // Add/Update Patient Marker on map
                    updatePatientMarkerOnMap(patientLat, patientLng);

                    // Calculate distance from current ambulance location
                    const ambLat = parseFloat(document.getElementById('txtProviderLat').value);
                    const ambLng = parseFloat(document.getElementById('txtProviderLng').value);

                    if (ambLat && ambLng && !isNaN(ambLat) && !isNaN(ambLng)) {
                        const distance = calculateDistance(ambLat, ambLng, patientLat, patientLng);
                        document.getElementById('distanceDisplay').textContent = distance + ' km';
                    } else {
                        document.getElementById('distanceDisplay').textContent = 'Ambulance at hospital';
                    }

                    // Fit bounds to show all markers
                    fitMapBounds();
                } else {
                    document.getElementById('patientLocationDisplay').textContent = 'Location not available';
                    document.getElementById('distanceDisplay').textContent = 'N/A';
                }
            }
        },
        function(error) {
            console.error('Error loading emergency data:', error);
            
            // Fallback to grid data if AJAX fails
            if (patientLat && patientLng && !isNaN(patientLat) && !isNaN(patientLng)) {
                document.getElementById('patientLocationDisplay').textContent =
                    `Lat: ${patientLat.toFixed(6)}, Lng: ${patientLng.toFixed(6)}`;
                updatePatientMarkerOnMap(patientLat, patientLng);
                
                const ambLat = parseFloat(document.getElementById('txtProviderLat').value);
                const ambLng = parseFloat(document.getElementById('txtProviderLng').value);
                
                if (ambLat && ambLng && !isNaN(ambLat) && !isNaN(ambLng)) {
                    const distance = calculateDistance(ambLat, ambLng, patientLat, patientLng);
                    document.getElementById('distanceDisplay').textContent = distance + ' km';
                }
                
                fitMapBounds();
            }
        }
    );

    // Highlight the selected emergency row
    highlightSelectedEmergency(emergencyId);
}

function updatePatientMarkerOnMap(lat, lng) {
    if (patientMarker) {
        // Update existing marker
        patientMarker.setLngLat([lng, lat]);
    } else {
        // Create new marker
        patientMarker = new mapboxgl.Marker({ color: '#007bff' })
            .setLngLat([lng, lat])
            .setPopup(new mapboxgl.Popup().setHTML('<strong>👤 Patient Location</strong>'))
            .addTo(map);
    }
}

function highlightSelectedEmergency(emergencyId) {
    // Remove highlighting from all rows
    document.querySelectorAll('.btn-track').forEach(btn => {
        btn.closest('tr').style.backgroundColor = '';
    });

    // Highlight selected row
    document.querySelectorAll('.btn-track').forEach(btn => {
        if (btn.getAttribute('data-emergency-id') === emergencyId.toString()) {
            btn.closest('tr').style.backgroundColor = '#f3e8ff';
            btn.textContent = '✓ Tracking';
            btn.classList.add('btn-success');
            btn.classList.remove('btn-track');
        } else {
            btn.textContent = '🗺️ Track';
            btn.classList.remove('btn-success');
            btn.classList.add('btn-track');
        }
    });
}

// ============================================================================
// MAP UTILITIES
// ============================================================================

function fitMapBounds() {
    const bounds = new mapboxgl.LngLatBounds();
    let hasMarkers = false;

    // Include patient marker
    if (patientMarker) {
        bounds.extend(patientMarker.getLngLat());
        hasMarkers = true;
    }

    // Include ambulance marker
    if (ambulanceMarker) {
        bounds.extend(ambulanceMarker.getLngLat());
        hasMarkers = true;
    }

    // Include hospital marker
    if (hasMarkers) {
        bounds.extend(hospitalLocation);
        map.fitBounds(bounds, { padding: 80, duration: 1000 });
    } else {
        // No markers, just center on hospital
        map.flyTo({ center: hospitalLocation, zoom: 12, duration: 1000 });
    }
}

function calculateDistance(lat1, lng1, lat2, lng2) {
    // Haversine formula to calculate distance between two points
    const R = 6371; // Earth's radius in kilometers
    const dLat = (lat2 - lat1) * Math.PI / 180;
    const dLng = (lng2 - lng1) * Math.PI / 180;
    
    const a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
              Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) *
              Math.sin(dLng / 2) * Math.sin(dLng / 2);
    
    const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
    const distance = R * c;
    
    return distance.toFixed(2);
}

// ============================================================================
// AUTO-REFRESH FUNCTIONALITY
// ============================================================================

function startAutoRefresh() {
    // Refresh emergency list every 15 seconds
    autoRefreshInterval = setInterval(function () {
        if (currentEmergencyId) {
            // Fetch updated emergency status
            fetchEmergencyUpdate(currentEmergencyId);
        }
    }, 15000); // 15 seconds
}

function fetchEmergencyUpdate(emergencyId) {
    PageMethods.GetEmergencyStatus(
        emergencyId,
        function(result) {
            if (result) {
                const emergency = JSON.parse(result);
                console.log('Emergency status updated:', emergency);

                // Update patient location if it changed
                if (emergency.PatientLatitude && emergency.PatientLongitude) {
                    updatePatientMarkerOnMap(emergency.PatientLatitude, emergency.PatientLongitude);
                    
                    document.getElementById('patientLocationDisplay').textContent =
                        `Lat: ${emergency.PatientLatitude.toFixed(6)}, Lng: ${emergency.PatientLongitude.toFixed(6)}`;

                    // Recalculate distance
                    const ambLat = parseFloat(document.getElementById('txtProviderLat').value);
                    const ambLng = parseFloat(document.getElementById('txtProviderLng').value);

                    if (ambLat && ambLng && !isNaN(ambLat) && !isNaN(ambLng)) {
                        const distance = calculateDistance(
                            ambLat, ambLng, 
                            emergency.PatientLatitude, 
                            emergency.PatientLongitude
                        );
                        document.getElementById('distanceDisplay').textContent = distance + ' km';
                    }
                }

                // If emergency is completed, stop tracking
                if (emergency.Status === 'ArrivedAtHospital') {
                    clearInterval(autoRefreshInterval);
                    alert('Emergency completed! Patient has arrived at hospital.');
                    
                    // Reload the page to refresh the emergency list
                    setTimeout(() => {
                        window.location.reload();
                    }, 2000);
                }
            }
        },
        function(error) {
            console.error('Error fetching emergency update:', error);
        }
    );
}

// ============================================================================
// CLEANUP ON PAGE UNLOAD
// ============================================================================

window.addEventListener('beforeunload', function () {
    if (autoRefreshInterval) {
        clearInterval(autoRefreshInterval);
    }
});

// ============================================================================
// UTILITY FUNCTIONS
// ============================================================================

function confirmLogout() {
    return confirm('Are you sure you want to logout?');
}

// Initialize logging
console.log('[Provider Dashboard] Initialized with draggable ambulance at hospital location', {
    hospitalLocation: hospitalLocation,
    mapboxToken: mapboxgl.accessToken ? 'Set' : 'Not set'
});
    </script>
</asp:Content>