//
//  NewsResponse.swift
//  MoreContent
//
//  Created by vijay on 09/02/26.
//

import Foundation

struct NewsResponse: Decodable {
    let status: String
    let articles: [Article]?
}
