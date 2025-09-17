#!/bin/bash


echo "Waiting for Elasticsearch to start..."
until curl -s http://elasticsearch:9200 > /dev/null; do
  sleep 2
done

echo "Elasticsearch is up. Creating index and adding documents..."

curl -s -X PUT "http://elasticsearch:9200/parks" -H 'Content-Type: application/json' -d'
{
  "mappings": {
    "properties": {
      "title": { "type": "text" },
      "description": { "type": "text" },
      "date": { "type": "date" }
    }
  }
}
'

curl -s -X POST "http://elasticsearch:9200/parks/_doc" -H 'Content-Type: application/json' -d'{"id":"park_rocky-mountain","title":"Rocky Mountain","description":"Bisected north to south by the Continental Divide, this portion of the Rockies has ecosystems varying from over 150 riparian lakes to montane and subalpine forests to treeless alpine tundra.","date":"2025-09-17"}'

curl -s -X POST "http://elasticsearch:9200/parks/_doc" -H 'Content-Type: application/json' -d'{"id":"park_yellowstone","title":"Yellowstone","description":"Home to large scale geysers, hot springs, and rich wildlife including bison, bears, and wolves.","date":"2025-09-16"}'

curl -s -X POST "http://elasticsearch:9200/parks/_doc" -H 'Content-Type: application/json' -d'{"id":"park_yosemite","title":"Yosemite","description":"Known for its waterfalls, giant sequoias, and impressive granite cliffs like El Capitan and Half Dome.","date":"2025-09-15"}'

echo "Data initialized successfully."

