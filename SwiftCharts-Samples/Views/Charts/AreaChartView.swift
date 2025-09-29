//
//  AreaChartView.swift
//  SwiftCharts-Samples
//
//  Created by Steven Liu on 9/28/25.
//

import SwiftUI
import Charts

// MARK: Chapter 3 - Use area charts to display the variance of the data
// MARK: 3.1 for each data point we need a min and max, and the value itself
// MARK: 3.2 Use AreaMark(x:yStart:yEnd)

struct AreaChartView: View {
    @State private var showDailyAverage = false

    var body: some View {
        List {
            VStack(alignment: .leading) {
                VStack(alignment: .leading, spacing: 1) {
                    title

                    Chart {
                        ForEach(AreaChartModel.dataSeries) {
                            AreaMark(
                                x: .value("Month", $0.month),
                                yStart: .value("Daily Min", $0.dailyMin),
                                yEnd: .value("Daily Max", $0.dailyMax)
                            )
                            .opacity(0.3)

                            if showDailyAverage {
                                LineMark(
                                    x: .value("Month", $0.month),
                                    y: .value("Sales", $0.dailyAverage)
                                )
                            }
                        }
                    }
                    .frame(height: 240)
                    .animation(.spring, value: showDailyAverage)

                }

                Spacer(minLength: 50)

                Text("Options").opacity(0.5).font(.title3).padding(.bottom)

                Toggle("Show Daily Average", isOn: $showDailyAverage)
            }

        }
        .listRowSeparator(.hidden)

    }

    private var title: some View {
        VStack(alignment: .leading) {
            Text("Sales in Area Chart")
                .font(.callout)
                .foregroundStyle(.secondary)
            Text("Sales of Starbucks ")
                .font(.title2.bold())
        }
    }
}

struct AreaChartModel {
    static let dataSeries: [MonthlySales] = [
        MonthlySales(month: DateComponents(calendar: .current, year: 2022, month: 1).date!, sales: 3952, dailyAverage: 127, dailyMin: 95, dailyMax: 194),
        MonthlySales(month: DateComponents(calendar: .current, year: 2022, month: 2).date!, sales: 4044, dailyAverage: 130, dailyMin: 96, dailyMax: 189),
        MonthlySales(month: DateComponents(calendar: .current, year: 2022, month: 3).date!, sales: 3930, dailyAverage: 131, dailyMin: 101, dailyMax: 184),
        MonthlySales(month: DateComponents(calendar: .current, year: 2022, month: 4).date!, sales: 4217, dailyAverage: 136, dailyMin: 96, dailyMax: 193),
        MonthlySales(month: DateComponents(calendar: .current, year: 2022, month: 5).date!, sales: 4006, dailyAverage: 134, dailyMin: 104, dailyMax: 202),
        MonthlySales(month: DateComponents(calendar: .current, year: 2022, month: 6).date!, sales: 3994, dailyAverage: 129, dailyMin: 96, dailyMax: 190),
        MonthlySales(month: DateComponents(calendar: .current, year: 2022, month: 7).date!, sales: 4202, dailyAverage: 136, dailyMin: 96, dailyMax: 203),
        MonthlySales(month: DateComponents(calendar: .current, year: 2022, month: 8).date!, sales: 3749, dailyAverage: 134, dailyMin: 98, dailyMax: 200),
        MonthlySales(month: DateComponents(calendar: .current, year: 2022, month: 9).date!, sales: 4329, dailyAverage: 140, dailyMin: 104, dailyMax: 218),
        MonthlySales(month: DateComponents(calendar: .current, year: 2022, month: 10).date!, sales: 4084, dailyAverage: 136, dailyMin: 93, dailyMax: 221),
        MonthlySales(month: DateComponents(calendar: .current, year: 2022, month: 11).date!, sales: 4559, dailyAverage: 147, dailyMin: 104, dailyMax: 242),
        MonthlySales(month: DateComponents(calendar: .current, year: 2022, month: 12).date!, sales: 1023, dailyAverage: 170, dailyMin: 120, dailyMax: 250)
    ]
}

struct MonthlySales: Identifiable {
    var id = UUID()
    let month: Date
    let sales: Int
    let dailyAverage: Int
    let dailyMin: Int
    let dailyMax: Int
}





#Preview {
    AreaChartView()
}
