Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E3D606A327
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 16:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3t/TQ9zi;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=deC80WUv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E2CE81111;
	Thu, 10 Dec 2026 16:44:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bBINu9Ta-WkG; Thu, 10 Dec 2026 16:44:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8C9F981E91
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921041;
	b=SN4HRpmHE9GvJ53zI+xI582oHyYoJvj3Gg2Hzne4FJ1EDtF2qPes6a45iOA0t4unwBb4
	 proHTlv3yqfAySvSN7Xfrs1a3XHgDQwQSvvTpHGc6b5D7C029LaOyZKQWUC2+d2bXASLk
	 t0zW9KPsFG7DXJRWvZsXCxdUtDutBbUbbY2J/OMun4PpgZQqrVoELzmHRs/GXx3oSGPfP
	 WISsHAweO/kwvRhKfTFn9/hBumIKHwTk6Ir/dfYL54dZtqdnqMshHRxliAP+0KZlCnq8x
	 zoEyKkA7KD4BcMx7tKGLP6SMs8yOGdr+siegk0q7+WI6lSi9Bh/Hb2gieeRwNcHFLOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921041;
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
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=uyJaRiZbqbrszkA/LAW+WXsaoEbHkk+ZYnFoh+/HOX4=;
	b=kPdDY4+xwRBMi6R+mJWDHnN5ONk4bboSCNSFnfq4sHtr+manQ/+CtV4Yt6hsCLRFmLOB
	 o3+ZNzsPCT+/EwJeXJicWGk/nRHYmSumzpkREC7wx2mqXIb3g59MSRE+uTH+wjGJMn5GF
	 UeGuNN2j+HbQEh3X99UsfLgZlYVRp6L3IKPCQfeVTBzjOvHXX9N93PcBwbpuOXV+Myljl
	 8q7x2d2+CMd+AJKhEyB747XxiGF169vi3NijvYxTwLwtktJVJfUKsdWVDV8XTsSwrt9mp
	 5qU1nDM4MbT+yUKHOQgPpCrIlEWt0kojk7SgjxoZFSlOcmgGhNW2EfwcSmla/KTY2Dg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796921041;
	bh=uyJaRiZbqbrszkA/LAW+WXsaoEbHkk+ZYnFoh+/HOX4=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=3t/TQ9ziha5C+9dbqzcFIRnCvlq+OqEtesdhvm2s/bQsLkpcW6G6VBoPoSspWhdQI
	 kf4dZVBl4LaKflYCuNnziJHdXahTV74aXE6jZMA5LCB0wCt6qNSQjdhMDMp3KlOzUK
	 la8oE07y6z4wgDtfW7iE0AfmJ34GjNg+1ottvDsbb9baVrntnfzjiApK2xkl/QcMIV
	 7+l1FNz3DY3OK04jRmmnWtg6rEIqQ1fHyJ7+GTtnhTWo0T3+rqfXWzCSaWuDwebR+w
	 pZV37QWATq/JB5Oo3qULjoNK7+/VFegAlYS1zLfOXUnzf5Cup6/h72P2bmTQzeVatA
	 gpURl2xvx7/Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C9F981E91;
	Thu, 10 Dec 2026 16:44:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 46D482FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:44:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 389B960684
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:44:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id midu3tiRu1-s for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 16:43:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2A09B60B18
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.14;
 helo=mgamail.intel.com; envelope-from=ayush1x.singh@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=deC80WUv
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2A09B60B18
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796921039; x=1828457039;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=uyJaRiZbqbrszkA/LAW+WXsaoEbHkk+ZYnFoh+/HOX4=;
 b=deC80WUvNMyUmeuY25aodtjw1IJkB3G4nB8YkIOEZlf+SSOyY3pA5meu
 TyCAAItzMYpcM6lkFgGW+mUzXxH3Xonh3B16RZMtC8Edd5P7XPtWY7b3z
 x5kOJU0MM96WRNH/hKLqhRQe5xFzxx7B0CNCPrrLhpg7aKJJRWXcJAs9r
 oLge2FCUV/3CivQFTDaiKS+N3YEZvsaelNnA+RhCi644JOCusHCkTl1qL
 yw9U62t71oRO7PbrIFjhMoGVKi2DZeZEfTkz6l8Vhmhos82Mc9l+XgV4p
 C88/XtfTDiBDI3GUmtFfC3MsEC7V+/ktEyu0RLmCgGyc1ooy3MQcqcpXh Q==;
X-CSE-ConnectionGUID: t3RqY0/TS6a6l5nfxoHKnA==
X-CSE-MsgGUID: fK3vGPLSTN+VauZoqfBEzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5910917"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5910917"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 08:43:58 -0800
X-CSE-ConnectionGUID: GDLztu7SSju7v4ol4N/osA==
X-CSE-MsgGUID: 5M89zTtCQb+ZsF+wCvrCaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15817473"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 08:43:57 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 08:43:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 08:43:57 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.71) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 08:43:57 -0800
Received: from DM6PR11MB3978.namprd11.prod.outlook.com (2603:10b6:5:19a::14)
 by DSWPR11MB9847.namprd11.prod.outlook.com (2603:10b6:8:4e2::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:43:54 +0000
Received: from DM6PR11MB3978.namprd11.prod.outlook.com
 ([fe80::f43b:8079:e31e:73ca]) by DM6PR11MB3978.namprd11.prod.outlook.com
 ([fe80::f43b:8079:e31e:73ca%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:43:54 +0000
From: "Singh, Ayush1X" <ayush1x.singh@intel.com>
To: "Oros, Petr" <poros@redhat.com>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>
CC: "Oros, Petr" <poros@redhat.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Alexei
 Starovoitov" <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Jesper
 Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, "Anirudh Venkataramanan"
 <anirudh.venkataramanan@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, "Zaremba, Larysa" <larysa.zaremba@intel.com>, 
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "bpf@vger.kernel.org" <bpf@vger.kernel.org>
Subject: RE: [PATCH iwl-net] ice: keep the VLAN tag of priority-tagged frames
 with Rx stripping enabled
Thread-Topic: [PATCH iwl-net] ice: keep the VLAN tag of priority-tagged frames
 with Rx stripping enabled
Thread-Index: AQHdUllLPR/jKMamlkic4E36mKUIpbdW5cvw
Date: Thu, 10 Dec 2026 16:43:54 +0000
Message-ID: <DM6PR11MB397895E79680C63C01470E30A5542@DM6PR11MB3978.namprd11.prod.outlook.com>
References: <20261002103108.2513191-1-poros@redhat.com>
In-Reply-To: <20261002103108.2513191-1-poros@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB3978:EE_|DSWPR11MB9847:EE_
x-ms-office365-filtering-correlation-id: 270f1ce3-7862-47e5-428a-08df56dcc754
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|7416014|376014|11063799006|6133799003|18002099003|22082099003|261022105027099003|10067099003|261022075727099003|56012099006|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261009223027099003|261102123227099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: 8V3jkz2KsoG5XTWgylQUzQKJqDxlRXhkJO8aqV1SUBQ8ryayJabrgC+ZvcySdWZptjlFavwbOGfpdHLd+3j21dQZY8TToZltlkcKtweMxabSiUZfiJKpKoX2UerpQV2tND/1VmIOmKcNNEh0TKXssAxort+eAquRJRYagM74IfsSKn7L52I9aENZr2fvtMZytBhYZEjCeJUXUAAcI4j0zmCbdfTIaeXzGHUxMUNciy8B8v5HGL0KW7qiqlaRrqU2Hx+XxJbc104tHF3xVxP6YDLJWlh/lBOpQoO61bpmCpjmwuzRI+cST4xzQMij9kASrUrc5feyeWjo6G/Lo5Fxlwc0LaD/jYKS/wpbqlkHhRwpJ3sdP0/dLNOH78hDwPfxKs9+OovnNe4OWLY9vyvWVWvMD6A1FOvfmbg20wGbhxFk+y0v5D0kWqlOBsu1REe7we+RJUa0LVO7E3Mf2HNO50xGEgRjPINeibU1k0R5Ug28/ocgyxTkclC6HI6vZLRGTC0ixYm9b/4+IT7DWTYbxld1uC+I0Mq4y6wNtP3jnp7FmH9exhGkygbzHr6D66u5sCAb5BokKGCUVTSbwIGgowRr/TVPSsi/6Ld3RY2re5YxIYS+mJp1F134q0QRPSt9dwbZbJtkyZPokMboet9G2/GwLwaWL+f3zrHVO4aMoQl+YHzT2ybxrFAKbNPPPcbiEU0IZ4EmOLTQc9Tcr2oRim7p4FxGCccaR7UiEHWoPDY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB3978.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(11063799006)(6133799003)(18002099003)(22082099003)(261022105027099003)(10067099003)(261022075727099003)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021123027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?THZNam5uZmluaXorVWlXV1FRNGFoVVpLVHRhZ2FHUjZaNlgvNDV5MDZlQlds?=
 =?utf-8?B?ZUFoTzZ3V1hYWVNONWM0cU9CQmZqejhGV0dHdEZyRGptZExHVXNSVzlDL3Bh?=
 =?utf-8?B?ekYrWFJFaGwrNHhIMktmaGVhMVZMNzlQd0xJK3A2aFBHTUVnenlFNWFZYVZn?=
 =?utf-8?B?NVJqaTdGcHdJeWRtRnpFcFZHMWRjaHB3WUQvRmRqWU9qcnltazJCUFJSQTJB?=
 =?utf-8?B?b2R1NFJZNDVzdDlKaVdmNDAycit5T0x1RlNnS3lBUDBGdHJEcXBpUGJDSHht?=
 =?utf-8?B?TnBMa25jeWhpQ3dvMlVETlJ5ejFvT0xIbGM1ZnZRRGhDVndKNFlNVFczVmZx?=
 =?utf-8?B?YXdPamx6SDRNUktlOU9lQW9zeUpYcXI1QUw4MUw4U2RneWF4L0c0T05hcS8v?=
 =?utf-8?B?bElGc3gzaElqckl3NytNTnE4TFNXVmFlOXEvVjc4UUtKZ3FyRmcwbkMvSFJi?=
 =?utf-8?B?SzhhNkppR3BhSUNGKzFRN01nUDFHRFdaR0lFckR0S3FQc1pQc0UzTW81WVJR?=
 =?utf-8?B?S2NBOHV2eENVanU1RE91cXVValUwQXoycWhJRXl5b2RzMmw0MS9VM0pDMzY4?=
 =?utf-8?B?cGVtdU5obEt6ZlJVMVlzeHJFY3JTa0lSbmV1YU9zZmo4enRaeEZyWk5PeG44?=
 =?utf-8?B?NHpvUTlLSVZoZUQyNzhya1dLV2p4clJMMGIvVEpZN3Eyc1h0R3pIU29RaGph?=
 =?utf-8?B?Zm9TU1VlOWpaNkp2cERjYVlLQmRDckt0YUd3N2JZazhDRlBVY2pPQ3ZTVmI0?=
 =?utf-8?B?UkNYZFdrcDA5MDhaVGluaHh2RXo4M0ROVUNPU2U0RDlhdTJ3REZYd1dvYUt4?=
 =?utf-8?B?OHlrbUtpMWZzcm1Leis5YkVrMGhNdUxTY294OS9QemI1RjE2Y1NqRDJYNzlE?=
 =?utf-8?B?MHROekE3R0Y2M2gvM093ZWVjZktra0Nwa1RVN2szd2E5aDlzVWRrWURvSkM4?=
 =?utf-8?B?UXllVGlOSi9RZCtUeElWM3UvSUxYdjA3TzZkQXBhMW1RSmV2SFVWRk1UNWRE?=
 =?utf-8?B?SWRQekE3MGJpRGlJU1FpbHhvR2VwTjFtVVJXL3Z3SzFIdGZ5eTlTaFBaREhu?=
 =?utf-8?B?Y0JsQ3hEOTVRODIxMU9QdXBrNE5QVm55YnZocEc3cXdsMS9HUElUcnBvT3N2?=
 =?utf-8?B?S2NNTXFMc21QNGZ2ODJ3dWlXSjhqZU1BYTB5WUU2WHdmSmhIbHJuK3NsQS94?=
 =?utf-8?B?blBKOHlOUVJpVm01QUxuU1E4OE40VW9lMENQVUZleHFKNUM3YUtneU5QNU1r?=
 =?utf-8?B?eFZlb1RVYlFIK0NuNnN4V09DdnJsUlIxK2N0QzJHa2ZScGdGOGN5UVVabU50?=
 =?utf-8?B?eEJFMzZ4UzRHM3ZVdS9nNTI1VnJuNXE5UmZkQlkzUjlpZ2dkQjBGeHRNTDQ5?=
 =?utf-8?B?emdadW0ra2VmMEtnUlNocUJudFRzL0szNUw1SjFPNDVqaENnTUJDZmlVNEt5?=
 =?utf-8?B?cndhYmFNV0FucVNIcitReWFhZ2JXRy9QT0dGOG15eXZhZkNaM2JhMFVwWDV3?=
 =?utf-8?B?b21JeVNMNm1xU0FXZ0NzQUkrZGlFa00rd3hRNm1meTdXWWs1OWtuQVJHa3dC?=
 =?utf-8?B?NXBrTEFwdmphQ2V2Z3RYbzB2WmFDVlRZYWo1YXlTbE5VR210aXhNZnFhcmJF?=
 =?utf-8?B?Y0FDQmdjeExUeXV5UEU2em91dzNkNGt6b3VPRGVtWVZXRDNHOGVycFhyUkwy?=
 =?utf-8?B?SVJ5ZkFncFk3OGR5WW80djArZ0ZqRk9qSytRVHdnWjZEV094cGRudlBmTGgy?=
 =?utf-8?B?V0djVGNPeWd2TDdDaGhlQzNDY3VqM1pnTXcwWWp6NlFZOU5GVmI2THE4aVM1?=
 =?utf-8?B?ZjdOdUo1OEFJUFRpNW03Rnh6a2pnNlU4NFExNFJvdnZibEFOWXZUWGVQYzlN?=
 =?utf-8?B?Ly9VaW9Uc3RVTzRQRDMxZGdiNzRCelg2L3Y5L2g5bVNyeHJZblI3YW1ac2hw?=
 =?utf-8?B?TlJKbTRvQUFMSzI5Y3ByTm5GOEhyRjZ4V2JndWhITnBxR3daU0kvdWswNzlC?=
 =?utf-8?B?VjlPS1NnT0l0Rk5vN1ZaajRrR3ZpU2dMUEl4Wm9TK2IvSVJEM2pnd2REQUF1?=
 =?utf-8?B?RFNqbDFRNUd3U0hZMGVOcnJESGpyek12K3kzMVpTdzh1bXQ3czByRGRoWDdx?=
 =?utf-8?B?MlJMRFdTb1pGbitYV2lHYjd2enNsTUdJaFR1cUo4U1M3UXdvSSs2M3V2WFl5?=
 =?utf-8?B?bXVDeEdsblZxWjRaWTVJcnBzSC92VU5yWDVxcWhuZWpaRnVTTVBWK2poc0Yx?=
 =?utf-8?B?b0hMZU5FMi8yNXFWUlc2a1l4ZGFTTjAvcE5zN2VKNHhMN0F4WStTSkgralgx?=
 =?utf-8?B?TDNaZ0NTbm5FZ0FJSmVOa3VTbmZ3Z3EwUVlUY2FuYVVvRy96dXozUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: dvL6XXpVPoUaRko4kO2a/nSBPEe8nvoBiuAd2UUnY+8hfbQITYm8NYcY8wFQ9e2YYlnopRX9rT3BbZMBLMonNC/LbA9LONF7Zph+AEXH1A6jJZYdcNnwfxq94TFDyF/D9DAWS7QZtXx4mPhW+b9WAkOZyzoaGPdD1q64pPXc/NdpGW9U+nzkE79Ul+OOLyTjofLjAMtmX556XRDaGFWasLGw69rikxFO5hrvsuw6xjALLhDWZKCCyy1XakFJCIEKKkla1oE4QApbq90OowOL2WIz+gmbbKMIqkfebEyyCDRLL9W5UiZFMrekxd61eLD1IzvUMGfMNfetKBPcMapWLw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3978.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 270f1ce3-7862-47e5-428a-08df56dcc754
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 16:43:54.6756 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3mbd3cDkX+UbjlK+Hl83Kvc+xKPWzeomRbkMfJG/jkymxTLgVa9Ce3DIXdHFA4NNyuts6KizQAdTERPie0xUUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9847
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBQZXRyIE9yb3MgPHBvcm9zQHJl
ZGhhdC5jb20+IA0KPiBTZW50OiAwMiBPY3RvYmVyIDIwMjYgMTY6MDENCj4gVG86IG5ldGRldkB2
Z2VyLmtlcm5lbC5vcmcNCj4gQ2M6IE9yb3MsIFBldHIgPHBvcm9zQHJlZGhhdC5jb20+OyBOZ3V5
ZW4sIEFudGhvbnkgTCA8YW50aG9ueS5sLm5ndXllbkBpbnRlbC5jb20+OyBLaXRzemVsLCBQcnpl
bXlzbGF3IDxwcnplbXlzbGF3LmtpdHN6ZWxAaW50ZWwuY29tPjsgQW5kcmV3IEx1bm4gPGFuZHJl
dytuZXRkZXZAbHVubi5jaD47IERhdmlkIFMuIE1pbGxlciA8ZGF2ZW1AZGF2ZW1sb2Z0Lm5ldD47
IEVyaWMgRHVtYXpldCA8ZWR1bWF6ZXRAa2VybmVsLm9yZz47IEpha3ViIEtpY2luc2tpIDxrdWJh
QGtlcm5lbC5vcmc+OyBQYW9sbyBBYmVuaSA8cGFiZW5pQHJlZGhhdC5jb20+OyBBbGV4ZWkgU3Rh
cm92b2l0b3YgPGFzdEBrZXJuZWwub3JnPjsgRGFuaWVsIEJvcmttYW5uIDxkYW5pZWxAaW9nZWFy
Ym94Lm5ldD47IEplc3BlciBEYW5nYWFyZCBCcm91ZXIgPGhhd2tAa2VybmVsLm9yZz47IEpvaG4g
RmFzdGFiZW5kIDxqb2huLmZhc3RhYmVuZEBnbWFpbC5jb20+OyBTdGFuaXNsYXYgRm9taWNoZXYg
PHNkZkBmb21pY2hldi5tZT47IEFuaXJ1ZGggVmVua2F0YXJhbWFuYW4gPGFuaXJ1ZGgudmVua2F0
YXJhbWFuYW5AaW50ZWwuY29tPjsgRmlqYWxrb3dza2ksIE1hY2llaiA8bWFjaWVqLmZpamFsa293
c2tpQGludGVsLmNvbT47IFphcmVtYmEsIExhcnlzYSA8bGFyeXNhLnphcmVtYmFAaW50ZWwuY29t
PjsgaW50ZWwtd2lyZWQtbGFuQGxpc3RzLm9zdW9zbC5vcmc7IGxpbnV4LWtlcm5lbEB2Z2VyLmtl
cm5lbC5vcmc7IGJwZkB2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogW1BBVENIIGl3bC1uZXRd
IGljZToga2VlcCB0aGUgVkxBTiB0YWcgb2YgcHJpb3JpdHktdGFnZ2VkIGZyYW1lcyB3aXRoIFJ4
IHN0cmlwcGluZyBlbmFibGVkDQo+DQo+IFdpdGggUnggVkxBTiBzdHJpcHBpbmcgZW5hYmxlZCB0
aGUgaGFyZHdhcmUgYWxzbyBzdHJpcHMgdGFncyB3aXRoIFZJRCAwLCBidXQgaWNlX3JlY2VpdmVf
c2tiKCkgb25seSBwdXRzIHRoZSBzdHJpcHBlZCB0YWcgYmFjayB3aGVuIHRoZSBWSUQgaXMgbm9u
LXplcm8uIFByaW9yaXR5LXRhZ2dlZCBmcmFtZXMgcmVhY2ggdGhlIHN0YWNrIGFzIHVudGFnZ2Vk
IGFuZCBhIHZsYW4wIHVwcGVyIGRldmljZSBuZXZlciBzZWVzIHRoZW0sIHdoaWxlIHRoZSBzYW1l
IHRyYWZmaWMgd29ya3Mgd2l0aCByeHZsYW4gZGlzYWJsZWQuDQo+DQo+IEhpdCBieSBvdXIgUUUg
VkxBTiB0ZXN0IG9uIGFuIEU4MTAtWFhWLCB3aGVyZSBwaW5nIG92ZXIgdmxhbjAgZmFpbHMgYW5k
IHRjcGR1bXAgb24gdGhlIFBGIHNob3dzIHRoZSBwZWVyJ3MgcHJpb3JpdHktdGFnZ2VkIEFSUCBy
ZXF1ZXN0cyBhcnJpdmluZyB1bnRhZ2dlZC4gUmVwcm9kdWNlZCBvbiB0aGUgbmV0IHRyZWUgd2l0
aCBhIFBGIGFuZCBpdHMgVkYgYXMgdGhlIHBlZXIgaW4gYm90aCBzaW5nbGUgYW5kIGRvdWJsZSBW
TEFOIG1vZGUuIGk0MGUgaGFkIHRoZSBzYW1lIGJ1ZywgZml4ZWQgYnkgY29tbWl0DQo+IDJhNTA4
YzY0YWQyNyAoImk0MGU6IGZpeCBWTEFOLlRDSSA9PSAwIFJYIEhXIG9mZmxvYWQiKS4NCj4NCj4g
UHV0IHRoZSB0YWcgaW4gaWNlX3Byb2Nlc3Nfc2tiX2ZpZWxkcygpIGtleWVkIG9uIHRoZSBMMlRB
RzFQL0wyVEFHMlAgc3RhdHVzIGJpdHMsIGxldCBpY2VfZ2V0X3ZsYW5fdGNpKCkgcmVwb3J0IHdo
ZXRoZXIgYSB0YWcgd2FzIHN0cmlwcGVkICh0aGlzIGFsc28gZml4ZXMgdGhlIFhEUCBWTEFOIGhp
bnQgZm9yIGEgemVybyBUQ0kpIGFuZCBkcm9wIHRoZSBub3cgdHJpdmlhbCBpY2VfcmVjZWl2ZV9z
a2IoKS4NCj4NCj4gRml4ZXM6IDJiMjQ1Y2IyOTQyMSAoImljZTogSW1wbGVtZW50IHRyYW5zbWl0
IGFuZCBOQVBJIHN1cHBvcnQiKQ0KPiBGaXhlczogNzE0ZWQ5NDljNmYzICgiaWNlOiBJbXBsZW1l
bnQgVkxBTiB0YWcgaGludCIpDQo+IFNpZ25lZC1vZmYtYnk6IFBldHIgT3JvcyA8cG9yb3NAcmVk
aGF0LmNvbT4NCj4gLS0tDQo+IGRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2ljZS9pY2VfdHhy
eC5jICAgICB8ICA1ICstLS0NCj4gZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV90
eHJ4X2xpYi5jIHwgMjYgKysrKy0tLS0tLS0tLS0tLS0tICBkcml2ZXJzL25ldC9ldGhlcm5ldC9p
bnRlbC9pY2UvaWNlX3R4cnhfbGliLmggfCAyNyArKysrKysrKysrKy0+IC0tLS0tLS0NCj4gZHJp
dmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV94c2suYyAgICAgIHwgIDUgKy0tLQ0KPiA0
IGZpbGVzIGNoYW5nZWQsIDIzIGluc2VydGlvbnMoKyksIDQwIGRlbGV0aW9ucygtKQ0KDQpUZXN0
ZWQtYnk6IFNpbmdoLCBBeXVzaDFYIDwgYXl1c2gxeC5zaW5naEBpbnRlbC5jb20gPiAoQSBDb250
aW5nZW50IHdvcmtlciBhdCBJbnRlbCkNCg==
