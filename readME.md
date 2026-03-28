## Notes on Compilation

This project was developed using an older version of Xcode, which may occasionally cause issues with file references not being recognized correctly.

If you encounter build errors related to missing files or unresolved symbols:

1. In Xcode, right-click the `homework2` project group.
2. Select **"Add Files to 'homework2'"**.
3. Re-add the existing project directories/files if necessary.

This should restore proper file references and allow the project to compile successfully.





## SwiftUI Preview Compatibility Note

This project includes SwiftUI `#Preview` blocks as required. However, my local development environment uses an older version of Xcode on unsupported hardware (2013 MacBook), which does not support the newer `#Preview` syntax.

As a result, code containing `#Preview` blocks produces the error:

**Use of unknown directive '#Preview'**

and does not compile locally.

To address this, I maintained two branches in the repository:

- **main**: A version of the project with `#Preview` blocks removed or commented out, which compiles and runs correctly in my local environment.
- **preview-version**: A version of the project with all required `#Preview` blocks included for compatibility with newer Xcode versions and for grading purposes.

Please use the `preview-version` branch when evaluating SwiftUI previews.

All application functionality has been fully implemented and tested locally using the compatible branch.