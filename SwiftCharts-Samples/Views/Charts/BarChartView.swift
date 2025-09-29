//
//  BarChartView.swift
//  SwiftCharts-Samples
//
//  Created by Steven Liu on 9/28/25.
//

import SwiftUI
import Charts

// MARK: Chapter 1
// MARK: 1.1 display bars horizontally with constant values using BarMark(x:y:)
// MARK: 1.2 display bars procedurally with a real dataset
// MARK: 1.3 customize bars styles
// MARK: 1.4 display stacked bars with multiple datasets (data series)

// MARK: 1.5 bar charts arent perfect for all datasets -> turn to line charts

struct BarChartView: View {

    @State private var showRuleMarks = false

    var body: some View {
        List {
            VStack(alignment: .leading) {
                VStack(alignment: .leading, spacing: 1) {
                    title
                    Chart {
                        ForEach(BarChartModel.dataSeries, id: \.name) {
                            BarMark(
                                x: .value("Name", $0.name),
                                y: .value("Sales", $0.sales)
                            )
                            .foregroundStyle(by: .value("Store", $0.store))
                        }

                        if showRuleMarks {

                            RuleMark(y: .value("Average Sales of Store A", BarChartModel.averageSalesOfStoreA))
                                .annotation(position: .topLeading) {
                                    Text("Average sales of store A")
                                        .font(.caption)
                                        .padding(5)
                                        .offset(x: 150)
                                }
                                .foregroundStyle(.red)

                            RuleMark(y: .value("Average Sales of Store B", BarChartModel.averageSalesOfStoreB))
                                .annotation(position: .topLeading) {
                                    Text("Average sales of store B")
                                        .font(.caption)
                                        .padding(5)
                                        .offset(x: 150)
                                }
                                .foregroundStyle(.red)

                        }
                    }
                    .chartPlotStyle(content: { plotArea in
                        plotArea
                            .frame(height: 300)
                            .background(.green.opacity(0.2))
                            .border(.green, width: 1)
                    })
                    .chartForegroundStyleScale([
                        "Store A": .blue,
                        "Store B": .green
                    ])
                }

                Spacer(minLength: 50)
                
                Text("Options").opacity(0.5).font(.title3).padding(.bottom)
                Toggle("Show Average", isOn: $showRuleMarks)
            }
        }
    }

    private var title: some View {
        VStack(alignment: .leading) {
            Text("Sales in bar chart")
                .font(.callout)
                .foregroundStyle(.secondary)
            Text("Sales of starbucks by stores")
                .font(.title2.bold())
        }
    }
}

struct BarChartModel {
    static let dataSeries = [
        // MARK: Store A's data (high + consistent → higher average, low variance)
        (store: "Store A", name: "Latte", sales: 950),
        (store: "Store A", name: "Macchiato", sales: 930),
        (store: "Store A", name: "Pumpkin Spice Latte", sales: 920),
        (store: "Store A", name: "Cold Brew", sales: 940),
        (store: "Store A", name: "Frappuccino", sales: 960),
        (store: "Store A", name: "Americano", sales: 945),

        // MARK: Store B's data (lower average, huge variance)
        (store: "Store B", name: "Latte", sales: 100),
        (store: "Store B", name: "Macchiato", sales: 450),
        (store: "Store B", name: "Pumpkin Spice Latte", sales: 1100),
        (store: "Store B", name: "Cold Brew", sales: 300),
        (store: "Store B", name: "Frappuccino", sales: 50),
        (store: "Store B", name: "Americano", sales: 700)
    ]

    static var maxSales: Double {
        let allSales = Self.dataSeries.map { $0.sales }
        return Double(allSales.max()!)
    }

    static var averageSalesOfStoreA: Double {
        let allSales = dataSeries.filter { $0.store == "Store A" }.map { $0.sales }
        let sum = allSales.reduce(0, +)
        return allSales.isEmpty ? 0 : Double(sum) / Double(allSales.count)
    }

    static var averageSalesOfStoreB: Double {
        let allSales = dataSeries.filter { $0.store == "Store B" }.map { $0.sales }
        let sum = allSales.reduce(0, +)
        return allSales.isEmpty ? 0 : Double(sum) / Double(allSales.count)
    }
}


#Preview {
    BarChartView()
}
