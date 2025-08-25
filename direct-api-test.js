import https from 'https';

// DataForSEO API credentials
const username = "david@seobide.com";
const password = "86c9917a37114162";

function makeDataForSEORequest(endpoint, postData) {
  return new Promise((resolve, reject) => {
    const auth = Buffer.from(`${username}:${password}`).toString('base64');
    
    const options = {
      hostname: 'api.dataforseo.com',
      path: endpoint,
      method: 'POST',
      headers: {
        'Authorization': `Basic ${auth}`,
        'Content-Type': 'application/json',
        'Content-Length': Buffer.byteLength(JSON.stringify(postData))
      }
    };

    const req = https.request(options, (res) => {
      let data = '';
      
      res.on('data', (chunk) => {
        data += chunk;
      });
      
      res.on('end', () => {
        try {
          const jsonData = JSON.parse(data);
          resolve(jsonData);
        } catch (error) {
          reject(new Error(`Failed to parse JSON: ${error.message}`));
        }
      });
    });

    req.on('error', (error) => {
      reject(error);
    });

    req.write(JSON.stringify(postData));
    req.end();
  });
}

async function testKeywordOverview() {
  console.log("🔍 Testing Keyword Overview API...");
  
  const postData = [{
    keywords: ["Experto en Desarrollo Software"],
    location_name: "Spain",
    language_code: "es"
  }];

  try {
    const result = await makeDataForSEORequest('/v3/dataforseo_labs/google/keyword_overview/live', postData);
    
    if (result.status_code === 20000) {
      console.log("✅ Success! Keyword Overview Results:");
      if (result.tasks && result.tasks[0] && result.tasks[0].result) {
        const kw = result.tasks[0].result[0];
        console.log(`   • Keyword: "${kw.keyword}"`);
        console.log(`   • Search Volume: ${kw.keyword_info?.search_volume || 'N/A'} searches/month`);
        console.log(`   • CPC: $${kw.keyword_info?.cpc || 'N/A'}`);
        console.log(`   • Competition Level: ${kw.keyword_info?.competition_level || 'N/A'}`);
        console.log(`   • Competition Index: ${kw.keyword_info?.competition || 'N/A'}`);
      } else {
        console.log("❌ No results in response");
      }
    } else {
      console.error("❌ API Error:", result.status_message);
    }
  } catch (error) {
    console.error("❌ Request Error:", error.message);
  }
}

async function testSearchVolume() {
  console.log("\n📊 Testing Search Volume API...");
  
  const postData = [{
    keywords: [
      "Experto en Desarrollo Software",
      "desarrollador software",
      "programador senior",
      "ingeniero software",
      "desarrollador full stack"
    ],
    location_name: "Spain",
    language_code: "es"
  }];

  try {
    const result = await makeDataForSEORequest('/v3/keywords_data/google_ads/search_volume/live', postData);
    
    if (result.status_code === 20000) {
      console.log("✅ Success! Search Volume Results:");
      if (result.tasks && result.tasks[0] && result.tasks[0].result) {
        result.tasks[0].result.forEach((kw, index) => {
          console.log(`   ${index + 1}. "${kw.keyword}"`);
          console.log(`      • Volume: ${kw.search_volume || 'N/A'} searches/month`);
          console.log(`      • CPC: $${kw.cpc || 'N/A'}`);
          console.log(`      • Competition: ${kw.competition || 'N/A'}`);
        });
      } else {
        console.log("❌ No results in response");
      }
    } else {
      console.error("❌ API Error:", result.status_message);
    }
  } catch (error) {
    console.error("❌ Request Error:", error.message);
  }
}

async function testKeywordIdeas() {
  console.log("\n💡 Testing Keyword Ideas API...");
  
  const postData = [{
    keywords: ["Experto en Desarrollo Software"],
    location_name: "Spain",
    language_code: "es",
    limit: 15
  }];

  try {
    const result = await makeDataForSEORequest('/v3/dataforseo_labs/google/keyword_ideas/live', postData);
    
    if (result.status_code === 20000) {
      console.log("✅ Success! Keyword Ideas Results:");
      if (result.tasks && result.tasks[0] && result.tasks[0].result) {
        result.tasks[0].result.slice(0, 10).forEach((kw, index) => {
          console.log(`   ${index + 1}. "${kw.keyword}"`);
          console.log(`      • Volume: ${kw.keyword_info?.search_volume || 'N/A'}`);
          console.log(`      • CPC: $${kw.keyword_info?.cpc || 'N/A'}`);
          console.log(`      • Competition: ${kw.keyword_info?.competition_level || 'N/A'}`);
        });
      } else {
        console.log("❌ No results in response");
      }
    } else {
      console.error("❌ API Error:", result.status_message);
    }
  } catch (error) {
    console.error("❌ Request Error:", error.message);
  }
}

async function main() {
  console.log("🚀 Testing DataForSEO API directly for 'Experto en Desarrollo Software' in Spain");
  console.log("=".repeat(80));
  
  await testKeywordOverview();
  await testSearchVolume();
  await testKeywordIdeas();
  
  console.log("\n" + "=".repeat(80));
  console.log("🎉 Direct API testing completed!");
}

main().catch(console.error);