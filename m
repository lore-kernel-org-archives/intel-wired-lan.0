Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023C3606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 09:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sKIyCYic;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PpNZ1mww
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CA32D60641;
	Mon, 21 Dec 2026 09:42:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hc-N5B2YNrAi; Mon, 21 Dec 2026 09:42:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1DF0D6060E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797846144;
	b=l1YV+lw/lH/34nUofcYxuR1LHMsD7+31s7tkhiAqxv0rA/Le8tN4qFZPycGgOSmUwu2t
	 mCvOft3qI/UDr1Bt+jso8fDqEO+ksQ5ujDhmShF6tVVCLb+X60ZDuV+N/eZppRjGjXFg5
	 js9JV+Bm0vKBiL3duKQ1kZJI9e1xd8xZjw8on4HHKFesiYuKo6SGfDtY5M8vHCHqVKM/o
	 6aNtGNo5iad3UTy/EehrYbZDE8zDIWvWDq3XyfWa+XSP+/YQzNUWPKigBL9qClLQlO4qT
	 ztTkUOJqEK7Zw4kr8V+prda3sg6sUCQkGX01Fng5yAk0GtdiVyU7Iw1IswuBBs13gKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797846144;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=s66nHsQ3QSqhFNPY6XW6eNS8rHmW+L6e6cG/BSRy2DE=;
	b=MUqRDAkq7IGLD+53Dzr0N1rDeFMymZ5VGKW77P+gkKraqIO47oFREe65Xv19C5qorGVh
	 5/NJL+DbtBD6ZVK+dUlcBfJjlbN6cWmlxcQOem7xkPTxXPC9WwYkaZYmUOjM1ziQnZiiE
	 TxzfQ3rBbcfHlu5hJl4k1RcXmYJF2BaFaYzsiZKVjsaLFcoBmWF3qF83wzXSyiCw1JnAd
	 U9AzgW7ak8sPoqatCNFU9a0kJ2pQbC/YeG7jmBKQJnKjJs4FA+N8k5N7XPuiNZsOQ4cvJ
	 MxVD8etX18w/0mHCIx8cmvDe232nKcvfCcWf8YykCGGt1XjYpXAXa4zGbVxEdEyQwxQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797846144;
	bh=s66nHsQ3QSqhFNPY6XW6eNS8rHmW+L6e6cG/BSRy2DE=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sKIyCYicNfDm5bS2EL9pzw7hI+VwMGPjt3kTZIj5CIk3rHDduxJ6DKQl1iYN4NYO7
	 WORJMy6Jje9mk/VAUf28C162zTKDQUt5Jkg4EBzw0cR5XpjsppamNEZscb07Fk8+k6
	 MPn6Rb61SDx/BBWtiabvBk3bk5FnTUn/kToeKjScwdtEHrre+NB92OZx8nKWTp3UZf
	 PurZo+mVzT/fQTYD2JLpCLEFBIDIwaPNM30LCBerEsuJ+5Zc9ajrj6xeBWXG/0orO8
	 cLgm1bjwEZ2Y8ybJaF+lEVa4VpJN/oAlq3S07iVw1A138tn8i7nbc3y/fJcVCZ2SFl
	 rN7tgD+bqdZYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1DF0D6060E;
	Mon, 21 Dec 2026 09:42:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D240E2A8
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:42:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C338A405BF
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:42:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rsBqmEmeifny for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 09:42:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B600F405BD
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.10
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.10;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=PpNZ1mww
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B600F405BD
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797846142; x=1829382142;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=s66nHsQ3QSqhFNPY6XW6eNS8rHmW+L6e6cG/BSRy2DE=;
 b=PpNZ1mwwXY6iDHcr3FGAo0VZdIH0ea7d2Tq2lL0Fd40dAuOQjYWHH3eq
 8EECDBi68viB4DGAVsCCjKpBN1F3cGtwZU07FxxHufNFm9vkmAwhCqwQ1
 Q6Bu8h4MlLPJJW07Z5GAzGY6rIKJsGoi8ytbDWTVLHAjy3twJqZCCgdko
 o43vwtvGOVClOZnvVMnq8t01W3zO3jtBByyrGAv1pX8uxQAvhrs+RzNeT
 i3+MWJjCqvJaPB75EPvQvPx0FJ/SIoxjNfcXagZYX9VamaCs1aSHA9w6K
 Ioylym10z4398XWT37Wjm/v7I7NcScPAurLZByAAKPI7oUgfgFkjHyz7p A==;
X-CSE-ConnectionGUID: wXaHXfJ8TD+Wy7OKxH/Kbw==
X-CSE-MsgGUID: jaQADP62R2+3M/hpVZtlAg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6891837"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6891837"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:41:29 -0800
X-CSE-ConnectionGUID: LGIbpxBDQ02h0b3Hw1xBgw==
X-CSE-MsgGUID: UA7/CQQATQGO1MkodObz7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="10237624"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:41:28 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:41:28 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 01:41:28 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.10) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:41:27 -0800
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by IA1PR11MB9496.namprd11.prod.outlook.com (2603:10b6:208:5b3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:41:26 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 09:41:25 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: James Widner <jameswidner2@gmail.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>
CC: "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, "Fijalkowski,
 Maciej" <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>, "Kubalewski, Arkadiusz"
 <arkadiusz.kubalewski@intel.com>, Harshitha Ramamurthy
 <harshitha.ramamurthy@intel.com>, Przemyslaw Patynowski
 <przemyslawx.patynowski@intel.com>, Avinash Dayanand
 <avinash.dayanand@intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>, "Mitch
 Williams" <mitch.a.williams@intel.com>
Subject: RE: [PATCH iwl-net 4/5] i40e: report VF cloud filter delete failure
 to the VF
Thread-Topic: [PATCH iwl-net 4/5] i40e: report VF cloud filter delete failure
 to the VF
Thread-Index: AQHdkPjMJu9qTzCObUO8ldqbqlzUBrdnPOtg
Date: Mon, 21 Dec 2026 09:41:25 +0000
Message-ID: <PH0PR11MB590212C71371F94E5C9800C8F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
 <20261221030835.2626358-5-jameswidner2@gmail.com>
In-Reply-To: <20261221030835.2626358-5-jameswidner2@gmail.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|IA1PR11MB9496:EE_
x-ms-office365-filtering-correlation-id: 72b408f8-beda-49ea-18a6-08df5f4694c0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|5023799004|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261026121527099003|38070700021|10067099003;
x-microsoft-antispam-message-info: wA3uqbygWaqUlD6hK4oY9T+vflL86Pafnjuyqh6Q8nTN9iCa4uwEwRHaY+OWpHk9TBMbY28w3PfOvCi3iToLX+FPu9LDFnnlBTSpMSyOkdO90pHLchhmDE8o2Ld9s1SiAFbNEuRwr2TFPmZ/71QFCD1kBrCvkKLhGnZnvJem3mS1+6Q4iEjuNuixN87NletYB8OR3hgdeXFqCCsfad6XM+drZWHN2DhEY+QteH97RbyHiuE3TePTefEwRK7oROxLKoNQVYgD+lDx9UueGhKTpvJ+by5xRCXz8oXOkxynZj7j49rfKh01mCbmrRF/kI9DE6q+GWWK1q+LwGVY7PET1MqWxd9VrwUf/yIf7kmQdaHDzvzlZ3j9aPH02l4MxjZ7b116I2amDxdAdJKlaAOpgioFktwbRCCT5eA82azkM1XtVtgHSxWBTVOZzo16K20FN8QSR5yoOhhr1N88si2iLueB8AQbrZQgF5uoAEDYnCWSMGS28iARPqKO0DsSWh5Som09oX+YNhPUXNWk06VbAgCeY5/trsLRAupY05APU+AJ4CKFhhnwbG236FWu/rBlKeNstkdqtllk/AWLKNdvYtkjizfMujypr8NZBKBsUJQ5AiGahCG19QQkXCyU6xV4jhLcT1MUkd5ltUrRNEAwceIyfpMIdc+9H1NJnpY/4f4i4ot+ZRmIzMufV4rFVwGP3dor5lTWD0g9N2i7SKdDLcjmBQFUJj/iQZDrLDPneag=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261026121527099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?saIJgmfnFHBG8ntsXa/n8Ln2kju28jxi7MtXG5/xgCc6SdDmkPuNsjhrIJJ7?=
 =?us-ascii?Q?OQ+aR+BeGyAvc/zixpQa07/DgS9A80ijYppwouxDhNrKAGnEHOC8II4yrEU1?=
 =?us-ascii?Q?AHhZo5lZuexYVEo10yiWEhZfUDF3MlPbP/sBMGIrtNnkuNc7285TG/WvKfUV?=
 =?us-ascii?Q?i2md/tTi6Orm8UGe61GhYhP3ACXzhMRAXEydmtamvGTdUBbVYuGU5DGlEdlv?=
 =?us-ascii?Q?6LpdSZc35/+g9W58EWMieMyTeZgIOst61zcT7DJlawciLL5Oku2GFAqQCXao?=
 =?us-ascii?Q?I1F8rRS4XKnDhsDm5Z1T0QzSpl+UTMFumvIn+U0JVLPBUoux2K++JLTdmbvA?=
 =?us-ascii?Q?akc4XrnuIqM/a06puJvyhCCoxfzAZ7HmWY3ApWq6YxwP0zd7WegZoK1Aq4bA?=
 =?us-ascii?Q?3doLHw9kuJPokK8h/cx8u6h3SdahtT3MSLqoW01NlAE9o+pD9yJ6DGLEdSCn?=
 =?us-ascii?Q?Ew8tKNeP5XoYj6wstd2oFCxaQjzaNWgQFtqtHItM6boq1Q5zitZt8TViMZ9t?=
 =?us-ascii?Q?lTnaQDumO39H9upSqf8JrKUG6bKeBeee8CG7S/vHkpXI2Qmh6P/DA9lkmich?=
 =?us-ascii?Q?sVyeEiw8eTWKk0opGamJn9E+kICKQYZG8dsQ0jo+FYt7D7x+1kLu2YhfDVff?=
 =?us-ascii?Q?39O8rlpU2w5WE4zbpPwDvCJw84vfJ7gL55yNPIVeu8kSsKPqSP8eNJENVy21?=
 =?us-ascii?Q?DyX/UzdCsExgrv4tfvZh1Hh8i6YqEWrhUNOVCgNtWMvUl8nG/TaXxT0G7I+9?=
 =?us-ascii?Q?umaRh4eUJRLS/iiNKQ7jSodhD/mA7NBcrgPBt0xKythswt8sb22DXTQZ/Zhk?=
 =?us-ascii?Q?00BF46CUIkRBaFfhxxcN7icoQPXsR1wkjTZayCO3SkkGw5ULyYIef0ADhRDo?=
 =?us-ascii?Q?auSvk/MZXJ3QNjYOhwjFdAyO7+fH3kRJ7eydcptcoUg7RT2PBpyiDaa42Pb6?=
 =?us-ascii?Q?mqPauJ13snHeQuNZZbQ89WAwqwPQZXmJtKrUGCypz5YuZqOJoWW/muB/fJU+?=
 =?us-ascii?Q?uvMt4ccRjOzHhHdwEL441IWp6aJXVmofE2TYsBfvQlz6k0uy+992ns0jF+kX?=
 =?us-ascii?Q?/VU0bscvrvyP/SrAsbBFHSZyjU7TYsE844OcnZcjy87WQ7sFFDSfRFTMoHGC?=
 =?us-ascii?Q?G5c6DipbQxfzx8uLlZOiChsWYMRth8UbWj36s7ZZwTfd80Ps277hiXLtlizs?=
 =?us-ascii?Q?H2vStzHfEwDPAfWTXLnoIrq1yFBMxuG45BtTZ2pMBou/MgJ3PMamFqzybrRJ?=
 =?us-ascii?Q?rsrZmuoh2QAJory+SQhuLo079Txg9XmQ585g2kdOGRkvE5k0Yut6GTnjzVrK?=
 =?us-ascii?Q?G+ha+rJ22IUphfRIeWc3KY4qrCFRDvDBHsy+P0enOUBKS3Fd5iBBuRYDkg76?=
 =?us-ascii?Q?DfkyEnBf2fJPe2xczBb0+QYK0SJhrnIOxx7ydqw1ZXAV/5ZqloGbgo3YqXUQ?=
 =?us-ascii?Q?gVyJvTstFrB8LwLaerpBINt8CggW7/NHnnIjq62OPmfH8n2eRSV+ze8HkRge?=
 =?us-ascii?Q?SGjJhBGUb45hPgWCsR2wG8fvpG70ilcPvjf42pNGy7njDPJY2ncCrUXAVp9d?=
 =?us-ascii?Q?MdDQvwe72CEaFPCrRbamQAil8GBq+5ONEDbTFzD4yvlFIPqb5tnI0YrWSljA?=
 =?us-ascii?Q?A9wgsoaZ4zNiv8chSW2Q7HLguY8ncbZyoiEzichbJKAjNjhUjMqTeor3yFO3?=
 =?us-ascii?Q?7ydDynQxdpp34M9vdOwvjKGqXxiCS7N30/Amch+AwFAgY0cG4Hfe5LO/sYkI?=
 =?us-ascii?Q?hmNvJRVctw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: OgxtcZRL13u4rCqoizR5Gywi7QC2M0SWmhmJDhRqur+yasHdOyJvBxC1v0PGW4Lzjn1hnlj+ppJyx50kINitujeLKOirOpVc/aQTv80B24GHB4FwrFod3YTQtSjWOdKq7Z9BMprQv4z9oXqltbMJ2QtkSEPd/SG4MHwTTZE6bEpX8c4dEKx0uG11Fl+lMOOFZrvR/dGBjiFKLuSk5C3f3NGf3mqrPrm23Ocd5hSgb6ZRoj+887OrS2uzmc9u7fJkvWG1GI1ZDZyRAE2qz7GcZbBuU3GIpgmqWJLpm3+rTqTPJwazgArwdIWYLOY03neFL5UlevwQlCaq9fv1H2PgFg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72b408f8-beda-49ea-18a6-08df5f4694c0
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 09:41:25.7500 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nUHZDj/zwAG0/6cMy4J3Y/5Q6rRCWCE/kjyeuuN3uPWmSKOx6AKM77Fucqafk95WRVCfF0rD51Eb5Dw3W7U1ZS3ejBSvZ/ikA2Qy5ECtY+0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9496
X-OriginatorOrg: intel.com
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: James Widner <jameswidner2@gmail.com>=20
Sent: Monday, December 21, 2026 4:09 AM

>i40e_vc_del_cloud_filter() stores the result of the delete in 'ret' but
>answers the VF with 'aq_ret', which is still zero. If either delete
>helper fails, the PF logs the error and keeps the filter in
>vf->cloud_filter_list, yet tells the VF that
>VIRTCHNL_OP_DEL_CLOUD_FILTER succeeded. With one delete pending, iavf
>then frees its copy of the filter, so the PF still has the filter while
>the VF has dropped it, and the VF logs nothing.
>
>The handler does not look the filter up before sending the delete, so a
>VF can also ask to delete a filter that the PF does not have. Whether
>the firmware fails such a delete was not checked; if it does, the VF now
>gets an error where it got success before.
>
>Use aq_ret for the result of the delete, as i40e_vc_add_cloud_filter()
>already does for the add.
>
>Tested on net with a KUnit run of i40e_vc_del_cloud_filter() in a QEMU
>guest, the firmware replaced by a stub that fails the delete: the VF is
>sent 0 without this patch and -EIO with it. Not tested on hardware or
>with a VF.
>
>This finding was researched and validated with substantial assistance
>from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
>Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
>and take responsibility for it.
>
>Fixes: e284fc280473 ("i40e: Add and delete cloud filter")
>Signed-off-by: James Widner <jameswidner2@gmail.com>
>---
>How iavf handles the reply was read, not run. The reply carries the
>helper's return value, as the add path and the other handlers in this
>file do; the add path got the same change in commit 4e20655e503e ("i40e:
>Fix adding unsupported cloud filters").
>
>The test code and the logs are available on request.
>
> drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 10 +++++-----
> 1 file changed, 5 insertions(+), 5 deletions(-)
>
>diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/=
net/ethernet/intel/i40e/i40e_virtchnl_pf.c
>index 74b6c0ed8..a5b8cb9b4 100644
>--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
>+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
>@@ -3789,7 +3789,7 @@ static int i40e_vc_del_cloud_filter(struct i40e_vf *=
vf, u8 *msg)
> 	struct i40e_vsi *vsi =3D NULL;
> 	struct hlist_node *node;
> 	int aq_ret =3D 0;
>-	int i, ret;
>+	int i;
>=20
> 	if (!i40e_sync_vf_state(vf, I40E_VF_STATE_ACTIVE)) {
> 		aq_ret =3D -EINVAL;
>@@ -3859,13 +3859,13 @@ static int i40e_vc_del_cloud_filter(struct i40e_vf=
 *vf, u8 *msg)
>=20
> 	/* Deleting TC filter */
> 	if (tcf.dst_port)
>-		ret =3D i40e_add_del_cloud_filter_big_buf(vsi, &cfilter, false);
>+		aq_ret =3D i40e_add_del_cloud_filter_big_buf(vsi, &cfilter, false);
> 	else
>-		ret =3D i40e_add_del_cloud_filter(vsi, &cfilter, false);
>-	if (ret) {
>+		aq_ret =3D i40e_add_del_cloud_filter(vsi, &cfilter, false);
>+	if (aq_ret) {
> 		dev_err(&pf->pdev->dev,
> 			"VF %d: Failed to delete cloud filter, err %pe aq_err %s\n",
>-			vf->vf_id, ERR_PTR(ret),
>+			vf->vf_id, ERR_PTR(aq_ret),
> 			libie_aq_str(pf->hw.aq.asq_last_status));
> 		goto err;
> 	}
>--=20
>2.43.0

Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>

