sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'pooja.ui.managepo',
            componentId: 'PurchaseItemSetObjectPage',
            contextPath: '/PurchaseOrderSet/ITEMS'
        },
        CustomPageDefinitions
    );
});