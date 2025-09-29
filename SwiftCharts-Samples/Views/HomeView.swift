//
//  ContentView.swift
//  SwiftCharts-Samples
//
//  Created by Steven Liu on 9/28/25.
//

import SwiftUI

struct HomeView: View {

    let charts = ChartOption.allCases

    var body: some View {
        NavigationStack {
            List(charts) { chart in
                NavigationLink(chart.rawValue, value: chart)
            }
            .navigationDestination(for: ChartOption.self) { chart in
                switch chart {
                case .area: AreaChartView()
                case .bar: BarChartView()
                case .line: LineChartView()
                case .point: PointChartView()
                }
            }
            .navigationTitle("Swift Charts Demo")
        }
    }

    enum ChartOption: String, CaseIterable, Identifiable {
        var id: UUID { UUID() }
        case area = "Area Chart"
        case bar = "Bar Chart"
        case line = "Line Chart"
        case point = "Point Chart"
    }
}

#Preview {
    HomeView()
}
