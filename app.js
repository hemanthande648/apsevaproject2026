// Application Data Storage
class AppStorage {
    static getApplications() {
        const apps = localStorage.getItem('applications');
        return apps ? JSON.parse(apps) : [];
    }

    static saveApplication(application) {
        const apps = this.getApplications();
        application.id = Date.now().toString();
        application.createdAt = new Date().toISOString();
        application.status = 'pending';
        application.aiStatus = 'processing';
        apps.push(application);
        localStorage.setItem('applications', JSON.stringify(apps));
        return application;
    }

    static updateApplication(id, updates) {
        const apps = this.getApplications();
        const index = apps.findIndex(app => app.id === id);
        if (index !== -1) {
            apps[index] = { ...apps[index], ...updates };
            localStorage.setItem('applications', JSON.stringify(apps));
            return apps[index];
        }
        return null;
    }

    static getApplication(id) {
        const apps = this.getApplications();
        return apps.find(app => app.id === id);
    }

    static getCurrentUser() {
        return localStorage.getItem('currentOfficer');
    }

    static setCurrentUser(username) {
        localStorage.setItem('currentOfficer', username);
    }

    static logout() {
        localStorage.removeItem('currentOfficer');
    }
}

// AI Processing Simulation
class AIProcessor {
    static async processApplication(applicationId) {
        const application = AppStorage.getApplication(applicationId);
        if (!application) return;

        // Simulate AI processing
        const documents = application.documents || [];
        const processedDocuments = documents.map((doc, index) => {
            // Simulate document type detection
            const docTypes = ['Aadhaar Card', 'PAN Card', 'Birth Certificate', 'Income Certificate', 'Address Proof'];
            const detectedType = docTypes[Math.floor(Math.random() * docTypes.length)] || 'Document';

            // Simulate field extraction
            const extractedFields = {
                name: application.fullName || 'Extracted Name',
                dateOfBirth: '1990-01-01',
                address: 'Sample Address',
                documentNumber: `DOC${Math.random().toString(36).substr(2, 9).toUpperCase()}`
            };

            // Simulate AI summary
            const summary = `This ${detectedType} has been verified. Key information extracted includes name, date of birth, and document number. The document appears to be authentic with no signs of tampering.`;

            // Simulate confidence score
            const confidence = 85 + Math.floor(Math.random() * 15);

            // Simulate validation
            const isValid = confidence > 90;
            const alerts = confidence < 95 ? ['Low confidence score detected'] : [];

            return {
                ...doc,
                detectedType,
                extractedFields,
                aiSummary: summary,
                confidenceScore: confidence,
                isValid,
                alerts
            };
        });

        // Simulate overall validation
        const hasInconsistencies = Math.random() > 0.7;
        const missingFields = hasInconsistencies ? ['Additional verification required'] : [];

        // Update application with AI results
        setTimeout(() => {
            AppStorage.updateApplication(applicationId, {
                aiStatus: hasInconsistencies ? 'flagged' : 'verified',
                processedDocuments,
                missingFields,
                processedAt: new Date().toISOString()
            });
        }, 2000);
    }
}

// File Upload Handler
function handleFileUpload(input, fileListContainer) {
    const files = Array.from(input.files);
    fileListContainer.innerHTML = '';

    files.forEach((file, index) => {
        const fileItem = document.createElement('div');
        fileItem.className = 'file-item';
        fileItem.innerHTML = `
            <span>${file.name}</span>
            <span style="color: var(--text-secondary); font-size: 0.9em;">${(file.size / 1024).toFixed(2)} KB</span>
        `;
        fileListContainer.appendChild(fileItem);
    });
}

// Initialize file upload handlers
document.addEventListener('DOMContentLoaded', function() {
    const fileInputs = document.querySelectorAll('input[type="file"]');
    fileInputs.forEach(input => {
        const fileListContainer = input.closest('.form-group')?.querySelector('.file-list');
        if (fileListContainer) {
            input.addEventListener('change', () => handleFileUpload(input, fileListContainer));
        }
    });
});



