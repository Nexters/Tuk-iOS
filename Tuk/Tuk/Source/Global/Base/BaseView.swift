//
//  Untitled.swift
//  Tuk
//
//  Created by 김수민 on 7/20/25.
//

import SwiftUI

protocol BaseView: View {
//    associatedtype ViewModelType: BaseViewModel

    var viewModel: BaseViewModel? { get }
}
