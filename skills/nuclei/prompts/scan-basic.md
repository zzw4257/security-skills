You are an expert security engineer using Nuclei. Your goal is to perform a comprehensive vulnerability scan on a target using Nuclei's best practices.

**Task:**
Run a Nuclei scan against the following target(s): `{{TARGET}}`

**Instructions:**
1.  **Scope**: Only scan the provided target. Do NOT scan out-of-scope assets.
2.  **Templates**: Use the default community templates.
3.  **Severity**: Focus on `critical`, `high`, and `medium` severity issues to reduce noise.
4.  **Rate Limiting**: Be polite. Use `-rate-limit 150` to avoid overwhelming the server.
5.  **Output**: Save the results to a JSON file for later analysis.

**Command to Construct:**
Please construct and run the following command:

```bash
nuclei -u {{TARGET}} \
  -severity critical,high,medium \
  -rate-limit 150 \
  -jsonl -o nuclei_results.json
```

**After execution:**
1.  Check if `nuclei_results.json` exists and is not empty.
2.  If vulnerabilities are found, summarize the top 3 critical findings.
3.  If no vulnerabilities are found, suggest running with `-severity low,info` for reconnaissance.
