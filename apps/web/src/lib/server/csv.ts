export function csvCell(value:unknown){let text=String(value??"");if(/^[=+\-@\t\r]/.test(text))text=`'${text}`;return `"${text.replaceAll('"','""')}"`;}
export function toCsv(rows:Record<string,unknown>[]){if(!rows.length)return"";const keys=Object.keys(rows[0]);return [keys.map(csvCell).join(","),...rows.map(row=>keys.map(k=>csvCell(row[k])).join(","))].join("\r\n");}

