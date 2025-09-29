//
//  LineChartView.swift
//  SwiftCharts-Samples
//
//  Created by Steven Liu on 9/28/25.
//

import SwiftUI
import Charts

// MARK: Chapter 2 - Use line charts to display sales of different Starbucks stores
// MARK: 2.1 Copy the code from barchart and replace the BarMark with LineMark(x:y:)
// MARK: 2.2 Customize the symbol of each data point
// MARK: 2.3 Customize the interpolation method to be catmullRom

struct LineChartView: View {
    @State private var showRuleMarks = false

    var body: some View {
        List {
            VStack(alignment: .leading) {
                VStack(alignment: .leading, spacing: 1) {
                    title
                    Chart {
                        ForEach(LineChartModel.dataSeries, id: \.name) {
                            LineMark(
                                x: .value("Name", $0.name),
                                y: .value("Sales", $0.sales)
                            )
                            .interpolationMethod(.catmullRom)
                            .foregroundStyle(by: .value("Store", $0.store))
                            .symbol(Circle().strokeBorder(lineWidth: 2))

                        }

                        if showRuleMarks {

                            RuleMark(y: .value("Average Sales of Store A", BarChartModel.averageSalesOfStoreA))
                                .annotation(position: .bottom) {
                                    Text("Average sales of store A")
                                        .font(.caption)

                                }
                                .foregroundStyle(.red)

                            RuleMark(y: .value("Average Sales of Store B", BarChartModel.averageSalesOfStoreB))
                                .annotation(position: .bottom) {
                                    Text("Average sales of store B")
                                        .font(.caption)

                                }
                                .foregroundStyle(.red)

                        }
                    }
                    .chartForegroundStyleScale([
                        "Store A": .blue,
                        "Store B": .green
                    ])
                    .frame(height: 240)
                    .animation(.spring, value: showRuleMarks)

                    Spacer(minLength: 50)

                    Text("Options").opacity(0.5).font(.title3).padding(.bottom)

                    Toggle("Show Average", isOn: $showRuleMarks)


                }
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

struct LineChartModel {
    static let dataSeries = [
        // MARK: Store A's data
        (store: "Store A", name: "Latte", sales: 950),
        (store: "Store A", name: "Macchiato", sales: 930),
        (store: "Store A", name: "Pumpkin Spice Latte", sales: 920),
        (store: "Store A", name: "Cold Brew", sales: 940),
        (store: "Store A", name: "Frappuccino", sales: 960),
        (store: "Store A", name: "Americano", sales: 945),

        // MARK: Store B's data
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
    LineChartView()
}
