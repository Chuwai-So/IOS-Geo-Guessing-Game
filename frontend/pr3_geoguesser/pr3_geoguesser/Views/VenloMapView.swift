/*
import SwiftUI
import MapKit

struct VenloMapView: UIViewRepresentable {
    @Binding var region: MKCoordinateRegion
    @Binding var selectedLocation: CLLocationCoordinate2D?
    @Binding var showOutsideCityAlert: Bool  // To trigger an alert in SwiftUI when user selects outside city
    
    // We need to have cityPolygon accessible in the Coordinator
    var cityPolygon: MKPolygon?
    
    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.delegate = context.coordinator

        // Set up the city polygon and the overlay as in VenloBorderMapView
        setupCityPolygon(on: mapView)

        // Set up the map region
        mapView.setRegion(region, animated: true)
        mapView.pointOfInterestFilter = .excludingAll
        
        // Add tap gesture recognizer
        let tapGesture = UITapGestureRecognizer(target: context.coordinator, action: #selector(context.coordinator.handleTap))
        mapView.addGestureRecognizer(tapGesture)
        
        return mapView
    }
    
    func updateUIView(_ uiView: MKMapView, context: Context) {
        uiView.setRegion(region, animated: true)
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func setupCityPolygon(on mapView: MKMapView) {
        // Array of coordinate tuples (longitude, latitude)
        let coordinateTuples = [
            (6.107408570520164, 51.35583037476172),
            (6.113074406269419, 51.35112002899584),
            (6.118956772314732, 51.346228870705204),
            (6.119570270452726, 51.3466346087817),
            (6.122637761144631, 51.34469604999481),
            (6.121988174881125, 51.344357920877144),
            (6.124456449965805, 51.34123560934415),
            (6.125908560784751, 51.34066602775823),
            (6.127664601775621, 51.34142546829975),
            (6.13018308791149, 51.33960959601083),
            (6.1303688230162265, 51.33905054246463),
            (6.129997352806754, 51.33905054246463),
            (6.1297778476833, 51.338945059898776),
            (6.127532136335162, 51.336887853096954),
            (6.129372602372939, 51.336655780183264),
            (6.130723403135619, 51.33720431426798),
            (6.130909138240327, 51.33707773006191),
            (6.129981462659657, 51.33615967349277),
            (6.1347929411701045, 51.337575504145065),
            (6.135096991739772, 51.333471651886384),
            (6.1288326634200985, 51.327805903119895),
            (6.129930189040493, 51.32731001134272),
            (6.131787540087657, 51.32644482561534),
            (6.134168326430171, 51.326265455799955),
            (6.1347930835588045, 51.3261177429157),
            (6.136515354529365, 51.32521032899774),
            (6.138374784954152, 51.32423699013498),
            (6.1397424707261905, 51.32397319805253),
            (6.141564112285977, 51.32381828494039),
            (6.143562885633855, 51.32323944406977),
            (6.144196643037105, 51.32326990956102),
            (6.1485354437205615, 51.321228676912426),
            (6.148194189733886, 51.32098494156992),
            (6.159346627637376, 51.315639587386755),
            (6.159492879346715, 51.319631055679736),
            (6.16163790440288, 51.321611426301814),
            (6.162088884767456, 51.32301760565824),
            (6.164233909824645, 51.32560711268383),
            (6.169401470188745, 51.32932356136121),
            (6.169157717341221, 51.33008509152961),
            (6.168475209368921, 51.33081614859259),
            (6.168377708229741, 51.331394893834556),
            (6.168269889210791, 51.33205456357547),
            (6.1684648914891795, 51.33296834383199),
            (6.170951170532021, 51.333181556604984),
            (6.17431495982558, 51.333059720856255),
            (6.178263755953253, 51.33342522713119),
            (6.178253296551958, 51.333248498438394),
            (6.178991164846707, 51.33344945215978),
            (6.178915486047799, 51.33361494279865),
            (6.180315543838333, 51.333934101629154),
            (6.181185850031937, 51.33392228097145),
            (6.183002141220328, 51.33413505234546),
            (6.185316794516126, 51.33462529491692),
            (6.188552063193981, 51.33508629124381),
            (6.189933201284816, 51.33500354865481),
            (6.191106222677121, 51.33494444671396),
            (6.192377147139666, 51.33468510122486),
            (6.193115015434387, 51.33469692168586),
            (6.194212358026931, 51.33488604864945),
            (6.193152854833841, 51.335831671764254),
            (6.191285167733298, 51.338067403100524),
            (6.1898851099427645, 51.339462093570575),
            (6.226367568726431, 51.36034271445703),
            (6.214769353191173, 51.38750642246907),
            (6.216543592710508, 51.38884845928513),
            (6.214500487447538, 51.38968726639783),
            (6.2176205124197566, 51.391559793707984),
            (6.226707233969449, 51.39929858476441),
            (6.226062070932102, 51.399466308360616),
            (6.226760999766981, 51.40030485955114),
            (6.211223302685056, 51.400908594418325),
            (6.205291943674439, 51.399464160920076),
            (6.206943021584152, 51.40547788644932),
            (6.188483232599879, 51.40105329950808),
            (6.180604683975815, 51.399201104643396),
            (6.180377805340584, 51.39900057868741),
            (6.179980767729774, 51.399047761344576),
            (6.179129783758611, 51.398894647700615),
            (6.17822226921902, 51.39859975430866),
            (6.177881951267267, 51.398623345849785),
            (6.171907480553415, 51.39711346267612),
            (6.17084871359117, 51.3960164069218),
            (6.162793166737771, 51.39594420453062),
            (6.161738179253916, 51.39625396514157),
            (6.161076226323132, 51.39621524518017),
            (6.160145355014606, 51.39581513699014),
            (6.141049411847945, 51.39450168486627),
            (6.140011308885391, 51.39926827695021),
            (6.140549175224635, 51.39939611265879),
            (6.137482120502284, 51.41245729236928),
            (6.137289745576851, 51.412479789757555),
            (6.1372536752787425, 51.412667267561346),
            (6.136832855130848, 51.41265976846401),
            (6.13637478287481, 51.41468414083343),
            (6.13566540033878, 51.41443668088701),
            (6.1356744644178605, 51.416664590527006),
            (6.134394249850516, 51.4167197557631),
            (6.133336190548619, 51.41390569757965),
            (6.131220066374254, 51.414655580793664),
            (6.128522356871372, 51.41346638489884),
            (6.128073103253428, 51.41457678427773),
            (6.124968777216452, 51.41473118708686),
            (6.124968777216452, 51.41549910847402),
            (6.123304874923804, 51.4153849588138),
            (6.123321537684035, 51.41588305454579),
            (6.1220070548741035, 51.41587267740297),
            (6.11975625652201, 51.41855228895099),
            (6.119523310200179, 51.41836551092567),
            (6.116551575448256, 51.42098172995833),
            (6.117183858318327, 51.42108548968301),
            (6.116518297401257, 51.421417519218835),
            (6.115187175568622, 51.42130338433796),
            (6.109432063831889, 51.42049383734519),
            (6.108625240068079, 51.420062576470144),
            (6.108348614778038, 51.420062576470144),
            (6.108417771101074, 51.41954505804844),
            (6.107426530477568, 51.42026383205152),
            (6.101813772010786, 51.41966781632817),
            (6.081927907699026, 51.42065976991216),
            (6.077761982661286, 51.42026009716486),
            (6.076521202771545, 51.41300896572045),
            (6.075763554067834, 51.41016981764736),
            (6.071972221120689, 51.406569910656685),
            (6.072856865475131, 51.40622829891993),
            (6.071417477731899, 51.40098536182933),
            (6.072599094999333, 51.397222487599095),
            (6.074368383708162, 51.39404212207472),
            (6.07630617610306, 51.39435754010282),
            (6.07575853912175, 51.39367413162711),
            (6.078412472184908, 51.393963267228),
            (6.08081364971855, 51.39322728210368),
            (6.0814455396091205, 51.392938143536895),
            (6.081698295138693, 51.3922021419215),
            (6.084773487418431, 51.39172899177319),
            (6.086063206095133, 51.39034950127541),
            (6.087663991116926, 51.38977118256861),
            (6.090360050102305, 51.38927171962112),
            (6.09057850885344, 51.37228037201115),
            (6.097487168983122, 51.36102369690067),
            (6.099594099524808, 51.35699921967762),
            (6.100662642629999, 51.354197951786716),
            (6.107408570520164, 51.35583037476172) // Closing the polygon
        ]
        
        // Convert tuples to CLLocationCoordinate2D objects
        var cityCoordinates = [CLLocationCoordinate2D]()
        for tuple in coordinateTuples {
            let longitude = tuple.0
            let latitude = tuple.1
            let coordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
            cityCoordinates.append(coordinate)
        }

        // Create the city polygon (hole)
        cityPolygon = MKPolygon(coordinates: cityCoordinates, count: cityCoordinates.count)
        
        // Define the outer polygon coordinates (covering the entire world)
        let outerCoordinates = [
            CLLocationCoordinate2D(latitude: 90.0, longitude: -180.0),
            CLLocationCoordinate2D(latitude: 90.0, longitude: 180.0),
            CLLocationCoordinate2D(latitude: -90.0, longitude: 180.0),
            CLLocationCoordinate2D(latitude: -90.0, longitude: -180.0),
            CLLocationCoordinate2D(latitude: 90.0, longitude: -180.0)
        ]
        
        // Create the outer polygon
        let outerPolygon = MKPolygon(coordinates: outerCoordinates, count: outerCoordinates.count, interiorPolygons: [cityPolygon!])
        
        // Add the overlays to the map
        mapView.addOverlay(outerPolygon)
        mapView.addOverlay(cityPolygon!)
    }
    
    class Coordinator: NSObject, MKMapViewDelegate {
        var parent: VenloMapView
        
        init(_ parent: VenloMapView) {
            self.parent = parent
            super.init()
        }
        
        @objc func handleTap(gestureRecognizer: UITapGestureRecognizer) {
            let mapView = gestureRecognizer.view as! MKMapView
            let locationInView = gestureRecognizer.location(in: mapView)
            let coordinate = mapView.convert(locationInView, toCoordinateFrom: mapView)
            
            // Check if coordinate is within the cityPolygon
            if let cityPolygon = parent.cityPolygon {
                let renderer = MKPolygonRenderer(polygon: cityPolygon)
                let mapPoint = MKMapPoint(coordinate)
                let point = renderer.point(for: mapPoint)
                if renderer.path.contains(point) {
                    // Point is inside the polygon
                    mapView.removeAnnotations(mapView.annotations)
                    let annotation = MKPointAnnotation()
                    annotation.coordinate = coordinate
                    mapView.addAnnotation(annotation)
                    parent.selectedLocation = coordinate
                } else {
                    // Point is outside the polygon
                    print("Selected location is outside the city border")
                    parent.showOutsideCityAlert = true
                }
            }
        }
        
        func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
            if let polygonOverlay = overlay as? MKPolygon {
                let renderer = MKPolygonRenderer(polygon: polygonOverlay)
                if polygonOverlay == parent.cityPolygon {
                    renderer.fillColor = UIColor.clear
                    renderer.strokeColor = UIColor.red
                    renderer.lineWidth = 5
                } else {
                    renderer.fillColor = UIColor.clear
                    renderer.strokeColor = UIColor.clear
                }
                return renderer
            }
            return MKOverlayRenderer(overlay: overlay)
        }
    }
}
*/
