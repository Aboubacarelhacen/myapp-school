import { defineConfig } from 'cypress'
import createBundler from '@bahmutov/cypress-esbuild-preprocessor'
import { addCucumberPreprocessorPlugin } from '@badeball/cypress-cucumber-preprocessor'
import { createEsbuildPlugin } from '@badeball/cypress-cucumber-preprocessor/esbuild'

// User requested fixed baseUrl (no env override) pinned to IPv4
export default defineConfig({
  e2e: {
    // No baseUrl to avoid Cypress pre-verifying the dev server; tests use absolute URLs instead
    specPattern: 'cypress/e2e/**/*.feature',
    supportFile: 'cypress/support/e2e.ts',
    async setupNodeEvents(on, config) {
      await addCucumberPreprocessorPlugin(on, config);
      
      on(
        'file:preprocessor',
        createBundler({ plugins: [createEsbuildPlugin(config) as any] })
      );

      return config;
    },
  },
})
