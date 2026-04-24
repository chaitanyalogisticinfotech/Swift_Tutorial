//
//  SerpResponse.swift
//  MoreContent
//
//  Created by vijay on 09/02/26.
//

import Foundation

struct SerpResponse: Decodable {
    let news_results: [Article]?
    let serpapi_pagination: Pagination?
}

struct Pagination: Decodable {
    let next: String?
}
