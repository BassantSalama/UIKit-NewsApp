//
//  NetworkMonitor.swift
//  UIKit-NewsApp
//
//  Created by mac on 22/12/2025.
//


import Foundation
import Network

final class NetworkMonitor {

    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "NetworkMonitor")

    var isConnected: Bool = true

    var onStatusChanged: ((Bool) -> Void)?

    init() {
        monitor.pathUpdateHandler = { [weak self] path in
            let connected = path.status == .satisfied
            self?.isConnected = connected
            self?.onStatusChanged?(connected)
        }
        monitor.start(queue: queue)
    }
}
