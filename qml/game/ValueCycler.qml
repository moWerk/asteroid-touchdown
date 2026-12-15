/*
 * Copyright (C) 2026 - Timo Könnecke <github.com/moWerk>
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program. If not, see <http://www.gnu.org/licenses/>.
 */

import QtQuick 2.6
import "."

/*!
    \qmltype ValueCycler
    \brief A minimal cycler showing only the current value, centered.

    Unlike OptionCycler there is no title label — just the value itself.
    Tap anywhere to advance to the next item. Wraps at end of array.
    The values may be numbers; prefix is only shown, never handed back.
*/
Item {
    id: root

    property var    valueArray:   []
    property var    currentValue: valueArray.length > 0 ? valueArray[0] : ""
    property string prefix:       ""
    property color  labelColor:   "#FFFFFF"

    signal valueChanged(var value)

    Label {
        anchors.centerIn: parent
        text: root.prefix + root.currentValue
        color: root.labelColor
        font.pixelSize: Dims.l(10)
        horizontalAlignment: Text.AlignHCenter
    }

    HighlightBar {
        z: -1           // the plate goes behind the text
        anchors.fill: parent
        onClicked: {
            if (valueArray.length === 0) return
            var i    = valueArray.indexOf(currentValue)
            var next = (i + 1) % valueArray.length
            valueChanged(valueArray[next])
        }
    }
}
