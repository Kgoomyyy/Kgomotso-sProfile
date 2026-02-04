<%@ Page Title="" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="Adoption.aspx.cs" Inherits="WebApplication1.WebForm11" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="AdoptionStyles.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="adoption-container">
        <!-- Page Header -->
        <div class="page-header">
            <h1><i class="fas fa-heart"></i> Adoption Services Centers</h1>
            <p>Find certified adoption centers and connect with our caring agents in Eastern Cape</p>
        </div>

        <!-- Search and Filter Section -->
        <div class="search-section">
            <div class="search-controls">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" 
                    placeholder="Search centers by name" />
                
                <asp:DropDownList ID="ddlRegion" runat="server" CssClass="form-control" 
                    AutoPostBack="true">
                     <asp:ListItem Value="" Text="All Cities" />
                    <asp:ListItem Value="Port Elizabeth" Text="Port Elizabeth" />
                    <asp:ListItem Value="East London" Text="East London" />
                    <asp:ListItem Value="Uitenhage" Text="Uitenhage" />
                    <asp:ListItem Value="Grahamstown" Text="Grahamstown" />
                    <asp:ListItem Value="King Williams Town" Text="King Williams Town" />
                    <asp:ListItem Value="Queenstown" Text="Queenstown" />
                    <asp:ListItem Value="Cradock" Text="Cradock" />
                    <asp:ListItem Value="Graaff-Reinet" Text="Graaff-Reinet" />
                    <asp:ListItem Value="Alice" Text="Alice" />
                    <asp:ListItem Value="Mthatha" Text="Mthatha" />
                    <asp:ListItem Value="Butterworth" Text="Butterworth" />
                    <asp:ListItem Value="Fort Beaufort" Text="Fort Beaufort" />
                </asp:DropDownList>
                
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-primary" OnClick="btnSearch_Click" />
                    
            </div>
        </div>

        <!-- Main Content Layout -->
        <div class="content-layout">
            <!-- Map Section -->
            <div class="map-section">
                <div class="section-header">
                    <h2><i class="fas fa-map-marker-alt"></i> Interactive Map</h2>
                </div>
               <div class="map-container" id="map" style="width:100%; height:400px;"></div>
            </div>

            <!-- Centers Section -->
            <div class="centers-section">
                <div class="centers-header">
                    <div class="section-header">
                        <h2><i class="fas fa-building"></i> Available Centers</h2>
                    </div>
                    <div class="centers-count">
                        <asp:Label ID="lblCenterCount" runat="server" Text="0 Centers" />
                    </div>
                </div>
                <div class="centers-list">

                    <asp:ScriptManager ID="ScriptManager1" runat="server" />

                    <asp:UpdatePanel ID="upCenters" runat="server">
                        <ContentTemplate>
                            <!-- Loading Panel -->
                            <asp:Panel ID="pnlLoading" runat="server" CssClass="loading" Visible="true">
                                Loading adoption centers...
                            </asp:Panel>

                            <!-- No Results Panel -->
                            <asp:Panel ID="pnlNoResults" runat="server" CssClass="no-results" Visible="false">
                                <i class="fas fa-search"></i>
                                <h3>No Centers Found</h3>
                                <p>Try adjusting your search criteria or region filter.</p>
                            </asp:Panel>

                            <!-- Centers Repeater -->
                            <asp:Repeater ID="rptCenters" runat="server" >
                                <ItemTemplate>
                                    <div class="center-card" data-center-id='<%# Eval("CenterID") %>'>
                                        <div class="center-name">
                                            <%# Eval("CenterName") %>
                                            <span class='center-status <%# Eval("StatusClass") %>'>
                                                <%# Eval("Status") %>
                                            </span>
                                        </div>
                                        <div class="center-details">
                                            <div class="center-info">
                                                <i class="fas fa-map-marker-alt"></i>
                                                <span><%# Eval("Location") %></span>
                                            </div>
                                            <div class="center-info">
                                                <i class="fas fa-phone"></i>
                                                <span><%# Eval("Phone") %></span>
                                            </div>
                                            <div class="center-info">
                                                <i class="fas fa-envelope"></i>
                                                <span><%# Eval("Email") %></span>
                                            </div>
                                            <div class="center-info">
                                                <i class="fas fa-users"></i>
                                                <span><%# Eval("Services") %></span>
                                            </div>
                                            <div class="center-info">
                                                <i class="fas fa-clock"></i>
                                                <span><%# Eval("OperatingHours") %></span>
                                            </div>
                                        </div>
                                        <asp:Button ID="btnContactAgent" runat="server" 
                                            Text="Contact Agent" 
                                            CssClass="contact-agent-btn"
                                            CommandName="ContactAgent"
                                            CommandArgument='<%# Eval("CenterID") %>'
                                             OnClientClick='<%# "window.location.href=\"tel:" + Eval("Phone") + "\"; return false;" %>'/>
                                    </div>
                                                    
                                </ItemTemplate>
                            </asp:Repeater>
                        </ContentTemplate>
                        <Triggers>
                            <asp:AsyncPostBackTrigger ControlID="btnSearch" EventName="Click"  />
                            <asp:AsyncPostBackTrigger ControlID="ddlRegion" EventName="SelectedIndexChanged" />
                        </Triggers>
                    </asp:UpdatePanel>
                </div>
            </div>
        </div>

         <asp:Button ID="btnFetchAgents" runat="server" Style="display:none;"  OnClick="btnFetchAgents_Click" />


        <!-- Agent Contact Modal -->
        <div id="agentModal" class="modal" runat="server">
            <div class="modal-content">
                <button type="button" class="modal-close" onclick="closeAgentModal()">
                    <i class="fas fa-times"></i>
                </button>
                <div class="agent-info" >
                    <div id="agentInfo" runat="server"></div>
                    <div class="agent-avatar">
                        <i class="fas fa-user-tie"></i>
                    </div>
                    <div class="agent-name" id="agentName">Loading...</div>
                    <div class="agent-title" id="agentTitle">Adoption Services Agent</div>
                    <div class="contact-methods" id="contactMethods">
                        <!-- Contact methods will be populated via JavaScript/Ajax -->
                    </div>
                </div>
            </div>
        </div>

        <!-- Hidden fields for postback -->
        <asp:HiddenField ID="hdnSelectedCenterID" runat="server" />
         <asp:HiddenField ID="hdnCentersJson" runat="server" />
    </div>
 <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/ol@v8.2.0/ol.css">
    <script src="https://cdn.jsdelivr.net/npm/ol@v8.2.0/dist/ol.js"></script>
    <script>
        var map;
        var vectorLayer;
        var vectorSource;

        function initMap() {
            // Check if the map is already initialized and clear it
            if (map) {
                map.setTarget(null);
                map = null;
            }

            vectorSource = new ol.source.Vector();
            vectorLayer = new ol.layer.Vector({
                source: vectorSource,
                style: new ol.style.Style({
                    image: new ol.style.Icon({
                        anchor: [0.5, 46],
                        anchorXUnits: 'fraction',
                        anchorYUnits: 'pixels',
                        src: 'https://cdn.rawgit.com/openlayers/ol3/master/examples/data/icon.png'
                    })
                })
            });

            map = new ol.Map({
                target: 'map',
                layers: [
                    new ol.layer.Tile({
                        source: new ol.source.OSM()
                    }),
                    vectorLayer
                ],
                view: new ol.View({
                    center: ol.proj.fromLonLat([25.6022, -33.9608]),
                    zoom: 8
                })
            });

            // Add a click handler to the map
            map.on('click', function (event) {
                map.forEachFeatureAtPixel(event.pixel, function (feature) {
                    var centerID = feature.get('centerID');
                    showAgentModal(centerID);
                });
            });

            updateMapMarkers();
        }

        function updateMapMarkers() {
            var centersJson = document.getElementById('<%= hdnCentersJson.ClientID %>').value;
            var centers = JSON.parse(centersJson || "[]");

            vectorSource.clear();

            if (centers.length === 0) {
                return;
            }

            var features = centers.map(function(center) {
                var coordinates = ol.proj.fromLonLat([center.Longitude, center.Latitude]);
                var feature = new ol.Feature({
                    geometry: new ol.geom.Point(coordinates)
                });
                feature.set('centerID', center.CenterID);
                return feature;
            });

            vectorSource.addFeatures(features);
            
            // Adjust map view to fit all markers
            var extent = vectorSource.getExtent();
            if (!ol.extent.isEmpty(extent)) {
                map.getView().fit(extent, {
                    padding: [50, 50, 50, 50],
                    maxZoom: 15
                });
            }
        }
        
        function showAgentModal(centerID) {
            __doPostBack('<%= btnFetchAgents.ClientID %>', centerID);
        }

        function closeAgentModal() {
            var modal = document.getElementById('agentModal');
            if (modal) {
                modal.style.display = 'none';
            }
        }

        window.addEventListener('load', function () {
            initMap();
        });

        var prm = Sys.WebForms.PageRequestManager.getInstance();
        prm.add_endRequest(function () {
            updateMapMarkers();
        });
    </script>
 
</asp:Content>