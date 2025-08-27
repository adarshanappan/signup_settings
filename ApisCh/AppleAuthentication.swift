//
//  AppleAuthentication.swift
//  ApisCh
//
//  Created by subin kurian on 26/08/25.
//

import SwiftUI
import AuthenticationServices
import LocalAuthentication
struct AppleAuthentication: View {
    
    @State private var isauth: Bool = false
    @State private var showerror: Bool = false
    @State private var errormsg: String = ""
    var body: some View {
        
        VStack{
            if isauth{
                
                Text("Welcome")
                
                Button {
                    isauth = false
                } label: {
                    Text("Sign Out")
                        .font(.headline)
                }

                }
            else{
            
                SignInWithAppleButton(.signIn ){ request in
                        request.requestedScopes = [.fullName,.email]
                        
                    }onCompletion:{ result in
                        handleapplesignin(result)
                    }
                    .signInWithAppleButtonStyle(.black)
                    .frame(width: 30,height: 50)
                    
                    .padding()
                Button(action: handleapplesigninbio) {
                    Text("face id")
                }
                
            }
            

        }
        .alert(isPresented: $showerror) {
            Alert(title: Text("Authentication Error"), message: Text(errormsg ?? "Unknown error"), dismissButton: .default(Text("OK")))
        }
    }
    func handleapplesignin(_ result: Result<ASAuthorization, Error>){
        switch result{
        case .success(let authorization):
            if let _ = authorization.credential as? ASAuthorizationAppleIDCredential{
                isauth = true
            }
        case .failure(let error):
            errormsg = error.localizedDescription
            showerror = true
        }
    }
    func handleapplesigninbio(){
        let context = LAContext()
        var error: NSError?
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error){
            let reson: String = "Authenticate with Face ID"
            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reson) { success, error in
                DispatchQueue.main.async {
                    if success{
                        isauth = true
                    }else{

                        errormsg = error?.localizedDescription ?? ""
                        showerror = true
                    }
                }
            }
        }
    }
}

#Preview {
    AppleAuthentication()
}
