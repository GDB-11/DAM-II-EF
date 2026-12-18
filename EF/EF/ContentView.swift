import SwiftUI

enum CasoDePrueba: String, CaseIterable, Identifiable {
    case serviciosPorVencer = "01 · Servicios que vencen pronto"
    case filaServicio = "02 · Fila de pago de servicios"
    case transferencias = "03 · Endpoint de transferencias"
    case contactosFavoritos = "04 · Contactos favoritos"

    var id: Self { self }

    @ViewBuilder
    var vista: some View {
        switch self {
        case .serviciosPorVencer: Caso01.ServiciosView()
        case .filaServicio: Caso02.ServiciosView()
        case .transferencias: Caso03.TransferenciasView()
        case .contactosFavoritos: Caso04.ContactosView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List(CasoDePrueba.allCases) { caso in
                NavigationLink(caso.rawValue, value: caso)
            }
            .navigationTitle("Casos")
            .navigationDestination(for: CasoDePrueba.self) { caso in
                caso.vista
            }
        }
    }
}

#Preview {
    ContentView()
}
