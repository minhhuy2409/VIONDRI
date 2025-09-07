// VIONdri/State & Managers/SpotifyManager.swift

import Foundation
import SpotifyiOS
import Combine

class SpotifyManager: NSObject, ObservableObject, SPTSessionManagerDelegate, SPTAppRemoteDelegate {

    // MARK: - Configuration
    private let spotifyClientID = "YOUR_CLIENT_ID" // <-- THAY THẾ
    private let spotifyRedirectURL = URL(string: "viondri-app://callback")!
    
    // MARK: - SDK Components
    private let configuration: SPTConfiguration
    private let sessionManager: SPTSessionManager
    let appRemote: SPTAppRemote
    
    // MARK: - State
    @Published var isConnected = false
    
    override init() {
        self.configuration = SPTConfiguration(clientID: spotifyClientID, redirectURL: spotifyRedirectURL)
        self.sessionManager = SPTSessionManager(configuration: configuration, delegate: nil)
        self.appRemote = SPTAppRemote(configuration: configuration, logLevel: .debug)
        super.init()
        self.sessionManager.delegate = self
        self.appRemote.delegate = self
    }
    
    // MARK: - Connection
    func connect() {
        if let session = sessionManager.session, !session.isExpired {
            appRemote.connectionParameters.accessToken = session.accessToken
            appRemote.connect()
            return
        }
        let scopes: SPTScope = [.appRemoteControl, .streaming]
        sessionManager.initiateSession(with: scopes, options: .default, campaign: nil)
    }
    
    func handleURLCallback(_ url: URL) {
        sessionManager.application(UIApplication.shared, open: url, options: [:])
    }
    
    // MARK: - SPTSessionManagerDelegate
    func sessionManager(manager: SPTSessionManager, didInitiate session: SPTSession) {
        appRemote.connectionParameters.accessToken = session.accessToken
        appRemote.connect()
    }
    
    func sessionManager(manager: SPTSessionManager, didFailWith error: Error) {
        print("❌ Lỗi Session:", error.localizedDescription)
    }
    
    // MARK: - SPTAppRemoteDelegate
    func appRemoteDidEstablishConnection(_ appRemote: SPTAppRemote) {
        DispatchQueue.main.async {
            self.isConnected = true
            print("✅ Spotify đã kết nối.")
        }
    }
    
    func appRemote(_ appRemote: SPTAppRemote, didFailConnectionAttemptWithError error: Error?) {
        DispatchQueue.main.async {
            self.isConnected = false
            print("❌ Lỗi kết nối App Remote:", error?.localizedDescription ?? "N/A")
        }
    }
    
    func appRemote(_ appRemote: SPTAppRemote, didDisconnectWithError error: Error?) {
        DispatchQueue.main.async {
            self.isConnected = false
            print("Spotify đã ngắt kết nối.")
        }
    }
}
