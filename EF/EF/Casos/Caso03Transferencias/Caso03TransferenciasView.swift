import SwiftUI

extension Caso03 {
    struct TransferenciasView: View {
        @State private var viewModel = TransferenciasViewModel()

        var body: some View {
            Form {
                Section("Sesión") {
                    TextField("DNI", text: $viewModel.dni)
                    SecureField("Contraseña", text: $viewModel.password)
                    Button("Iniciar sesión") {
                        Task { await viewModel.iniciarSesion() }
                    }
                }

                Section("Transferencia") {
                    TextField("Código de alumno", text: $viewModel.codigoAlumno)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                    Button("Consultar frecuentes") {
                        Task { await viewModel.consultarFrecuentes() }
                    }
                    .disabled(viewModel.token.isEmpty)
                    Button("Transferir") {
                        Task { await viewModel.transferir() }
                    }
                    .disabled(viewModel.token.isEmpty || viewModel.codigoAlumno.count < 2)
                }

                Section("Resultado") {
                    if viewModel.cargando {
                        ProgressView()
                    } else {
                        Text(viewModel.resultado)
                    }
                }
            }
            .disabled(viewModel.cargando)
            .navigationTitle("Transferencias")
        }
    }
}
