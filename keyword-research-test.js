import { Client } from "@modelcontextprotocol/sdk/client/index.js";
import { StdioClientTransport } from "@modelcontextprotocol/sdk/client/stdio.js";

class KeywordResearchClient {
  constructor() {
    this.mcp = new Client({ name: "keyword-research-client", version: "1.0.0" });
    this.transport = null;
  }

  async connect() {
    try {
      this.transport = new StdioClientTransport({
        command: process.execPath,
        args: ["/Users/dvillarrubia/test/kwresearch/mcp-server-typescript/build/main/main/cli.js"],
        env: {
          DATAFORSEO_USERNAME: "david@seobide.com",
          DATAFORSEO_PASSWORD: "86c9917a37114162",
          ENABLED_MODULES: "SERP,KEYWORDS_DATA,ONPAGE,DATAFORSEO_LABS,BACKLINKS,BUSINESS_DATA,DOMAIN_ANALYTICS,CONTENT_ANALYSIS",
          DATAFORSEO_FULL_RESPONSE: "false"
        }
      });
      
      await this.mcp.connect(this.transport);
      console.log("✅ Connected to DataForSEO MCP Server");
      return true;
    } catch (error) {
      console.error("❌ Failed to connect:", error.message);
      return false;
    }
  }

  async testKeywordIdeas() {
    console.log("\n🔍 Testing Google Keyword Ideas for 'Experto en Desarrollo Software'...");
    try {
      const result = await this.mcp.callTool({
        name: "dataforseo_labs_google_keyword_ideas",
        arguments: {
          keywords: ["Experto en Desarrollo Software"],
          location_name: "Spain",
          language_code: "es",
          limit: 20
        }
      });
      
      console.log("✅ Keyword Ideas Result:");
      console.log(JSON.stringify(result.content, null, 2));
    } catch (error) {
      console.error("❌ Keyword Ideas Error:", error.message);
    }
  }

  async testKeywordOverview() {
    console.log("\n📊 Testing Google Keyword Overview for 'Experto en Desarrollo Software'...");
    try {
      const result = await this.mcp.callTool({
        name: "dataforseo_labs_google_keyword_overview",
        arguments: {
          keywords: ["Experto en Desarrollo Software"],
          location_name: "Spain",
          language_code: "es"
        }
      });
      
      console.log("✅ Keyword Overview Result:");
      console.log(JSON.stringify(result.content, null, 2));
    } catch (error) {
      console.error("❌ Keyword Overview Error:", error.message);
    }
  }

  async testRelatedKeywords() {
    console.log("\n🔗 Testing Google Related Keywords for 'Experto en Desarrollo Software'...");
    try {
      const result = await this.mcp.callTool({
        name: "dataforseo_labs_google_related_keywords",
        arguments: {
          keywords: ["Experto en Desarrollo Software"],
          location_name: "Spain",
          language_code: "es",
          limit: 15
        }
      });
      
      console.log("✅ Related Keywords Result:");
      console.log(JSON.stringify(result.content, null, 2));
    } catch (error) {
      console.error("❌ Related Keywords Error:", error.message);
    }
  }

  async testKeywordSuggestions() {
    console.log("\n💡 Testing Google Keyword Suggestions for 'Experto en Desarrollo Software'...");
    try {
      const result = await this.mcp.callTool({
        name: "dataforseo_labs_google_keyword_suggestions",
        arguments: {
          keywords: ["Experto en Desarrollo Software"],
          location_name: "Spain",
          language_code: "es",
          limit: 15
        }
      });
      
      console.log("✅ Keyword Suggestions Result:");
      console.log(JSON.stringify(result.content, null, 2));
    } catch (error) {
      console.error("❌ Keyword Suggestions Error:", error.message);
    }
  }

  async testSearchVolume() {
    console.log("\n📈 Testing Google Ads Search Volume for 'Experto en Desarrollo Software'...");
    try {
      const result = await this.mcp.callTool({
        name: "keywords_data_google_ads_search_volume",
        arguments: {
          keywords: ["Experto en Desarrollo Software", "desarrollador software", "programador senior", "ingeniero software"],
          location_name: "Spain",
          language_code: "es"
        }
      });
      
      console.log("✅ Search Volume Result:");
      console.log(JSON.stringify(result.content, null, 2));
    } catch (error) {
      console.error("❌ Search Volume Error:", error.message);
    }
  }

  async testKeywordDifficulty() {
    console.log("\n🎯 Testing Bulk Keyword Difficulty for related terms...");
    try {
      const result = await this.mcp.callTool({
        name: "dataforseo_labs_bulk_keyword_difficulty",
        arguments: {
          keywords: [
            "Experto en Desarrollo Software",
            "desarrollador software",
            "programador senior",
            "ingeniero software",
            "desarrollador full stack",
            "arquitecto software",
            "consultor tecnológico",
            "desarrollador web senior"
          ],
          location_name: "Spain",
          language_code: "es"
        }
      });
      
      console.log("✅ Keyword Difficulty Result:");
      console.log(JSON.stringify(result.content, null, 2));
    } catch (error) {
      console.error("❌ Keyword Difficulty Error:", error.message);
    }
  }

  async testSearchIntent() {
    console.log("\n🎯 Testing Search Intent for 'Experto en Desarrollo Software'...");
    try {
      const result = await this.mcp.callTool({
        name: "dataforseo_labs_search_intent",
        arguments: {
          keywords: ["Experto en Desarrollo Software", "desarrollador software", "programador senior"],
          location_name: "Spain",
          language_code: "es"
        }
      });
      
      console.log("✅ Search Intent Result:");
      console.log(JSON.stringify(result.content, null, 2));
    } catch (error) {
      console.error("❌ Search Intent Error:", error.message);
    }
  }

  async disconnect() {
    try {
      await this.mcp.close();
      console.log("\n✅ Disconnected from MCP server");
    } catch (error) {
      console.error("❌ Disconnect error:", error.message);
    }
  }

  async runAllTests() {
    console.log("🚀 Starting comprehensive keyword research for 'Experto en Desarrollo Software' in Spain");
    
    if (await this.connect()) {
      await this.testKeywordOverview();
      await this.testKeywordIdeas();
      await this.testRelatedKeywords();
      await this.testKeywordSuggestions();
      await this.testSearchVolume();
      await this.testKeywordDifficulty();
      await this.testSearchIntent();
      await this.disconnect();
    }
    
    console.log("\n🎉 Keyword research tests completed!");
  }
}

// Run the tests
const client = new KeywordResearchClient();
client.runAllTests().catch(console.error);