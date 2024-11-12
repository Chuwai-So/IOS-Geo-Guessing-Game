import SwiftUI
import Combine

class ProfileViewModel: ObservableObject {
    @Published var profileImage: UIImage? = UIImage(named: "emoemoji")
}
