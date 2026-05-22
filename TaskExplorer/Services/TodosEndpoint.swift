//
//  TodosEndpoint.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 21/05/26.
//

import Foundation

protocol Endpoint {
    var url: URL { get }
    var method: HTTPMethod { get }
}

struct TodosEndpoint: Endpoint {
    init() {}
    
    var baseURL: URL {
        URL(string: "https://jsonplaceholder.typicode.com")!
    }
    
    var path: String {
        return "/todos"
    }
    
    var url: URL {
        baseURL.appendingPathComponent(path)
    }
    
    var method: HTTPMethod {
        return .get
    }
}
