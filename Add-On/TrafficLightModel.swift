//
//  TrafficLightModel.swift
//  Ludwig App (iOS)
//
//  Created by Alessandro Alberti on 03/12/21.
//

import Foundation

///**
// The type of disability of a patient as illustrated in the ["Legenda semafori"](https://www.dropbox.com/scl/fi/48usy2tfrawiaklpw6o88/Legenda-semafori.doc?dl=0&rlkey=2q4w9zbb4bvyqwvfcjh2nhfrm)
// -A: Red Circle
// -B: Red Circle with Yellow Outline
// -C: Yellow Circle
// -D: Yellow Circle with Green Outline
// -E: Green Circle
// -F: Green Circle with Yellow Outline
// */
//enum IgaType: Int, CaseIterable, Codable {
//    case A,B,C,D,E,F
//}


/// The two status of the IGA circle
enum trafficLightStatus: CaseIterable {
    case full
    case withRing
}
