//
//  PostalCodeService.swift
//  Zubear_WatchFinalApp Watch App
//
//  Created by Zubear Nassimi on 2023-12-11.
//  student ID : 991 628 529

import Foundation

//created new PostalCodeService because different API URL. Target Membership not practical here

class PostalCodeService {
    func fetchPostalCodes(completion: @escaping ([PostalCode]) -> ()) {
        let url = URL(string: "https://api.zippopotam.us/ca/on/oakville")!

        let task = URLSession.shared.dataTask(with: url) { data, _, error in
            guard let data = data, error == nil else { return }

            do {
                let postalCodeResponse = try JSONDecoder().decode(PostalCodeResponse.self, from: data)
                DispatchQueue.main.async {
                    completion(postalCodeResponse.places)
                }
            } catch {
                print(error)
            }
        }//task

        task.resume()
    }//func fetchPostalCodes
}//class
