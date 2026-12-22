Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F70606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 10:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=MLnTTua5;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FCIpGdrP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBDCB6089A;
	Tue, 22 Dec 2026 10:49:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rxz6xIyk4tfS; Tue, 22 Dec 2026 10:49:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E59D86085E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797936580;
	b=rv8aIs484vTHDpj/VPgqUCV4S/l+4tBXW5O3JINEBl4Crfet8VyGMTN8633oWHY68Xsd
	 44UKINCfox0qi7Ai4iOqz580cxUmkWZm9nGC2ct6KiNhPSXzeTjaZJR1n4MyPcpx/wQHC
	 Ipld8EEV6terEIWix7Qzv2kNPlSQhOfG2m7fQR3/+Ibg3zc13MlfKul0ZuRkTcLpJjA2+
	 uyzpUvLdLIQCmYAMQklX6ZWDMxa27TqGH/PCS72odMSyVac/MmUPr/F4Syv1ZbaxhfO3T
	 qFkX4HR8fZmLMrDoDpgp93MawJtJVRpd3cp4+O/qp/6sHKO1C/uF6qQZwHhfQNZdMoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797936580;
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
	bh=yPofQMVvl6rzv9HYeMjrELO3/NA3QelIow1REWV/hBo=;
	b=dHavKM0w8AnfvljTmCcgYTSFcnOUAVSVQM0tgY2rcfo7B43bVX9ZbMvHUkc3MUMUrrvq
	 pBhWaStDFYS7Hn1dogCmbbh4BBYXRAtYAsnsk2OxfVVNvrREPe2cvJ/y6jIZEr71KSQ+x
	 hEWV2NCUcyubMy69E94zw0CV7PGjET5p+zMD7pGxAWa+dzcXwtnRM+1E8fuKPIsLUYlj4
	 Ua0l68FiSXzcscULFz0ZlhP2PtHhT8ROj4Exv2nWRnrRyALDn1JZ1otY2Y1+9cmo105Z/
	 FACRawfhhNncdgsxiVSLYVRJpr3qg3RZ3KBxcOqLAyRN5KpYMJkqaKRWE0iW2b019FA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797936579;
	bh=yPofQMVvl6rzv9HYeMjrELO3/NA3QelIow1REWV/hBo=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MLnTTua54j5fFg1aE2MfGGRt1jyqLFXbFdXMd889bth0B8dpf8DrWDgiEvcTD3uNA
	 9TJOcq4oHoc+jLV6CJbCB15tqQj+e8RNFR9XAEVvnSIX9zvE6u3uqplkwzgh0HvGIk
	 RVy0IKOb/ZkMIoxvljpPxpC+ThWgo6yP7RPNK+BzQPZ0n83CTwd2/bPERahR+pqMuZ
	 9znce+PYnhYQ0LMPWKe3GmJd+mmWHaA3SmKC2GdTGisLQD/S1pCO1wrnynL8bED80r
	 d5BBkWjB0klRTguBQd57q86LV7Von26DbWpoScmXYDU9aEiSMzSvw8KnzDIXdca1yg
	 45aWF7eWRLi5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E59D86085E;
	Tue, 22 Dec 2026 10:49:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DDAA9DF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 10:49:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F302580DF9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 10:49:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5t2_IrdwNp4T for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 10:49:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EACDB80D73
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=arkadiusz.kubalewski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=FCIpGdrP
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EACDB80D73
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 10:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797936577; x=1829472577;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=yPofQMVvl6rzv9HYeMjrELO3/NA3QelIow1REWV/hBo=;
 b=FCIpGdrPCtKteMHrJ5HuGSmJDeY8UgLQkdSRoDr+/1pqlitp09XGYq9y
 LqyGXsvzE9wqOewU1Onru+0JWYXtbtCi8bq/ve09aP1ZM/g13aMSww8pa
 IcE+a/l7hxV7eZvPST/oy6hf3yLlcSD5BI+ojGZav5VXruVavM7g9lO4S
 QZhPtRLk1n4OaeMhU5gMyjxjJbDJGPC1fIuVA1bIjscgwxLkoTjXRDTXC
 ESCdg6/9Am9xlffbqlUVw7U6+Go9kbxFibeupU/zLLAlL8oeBBu9cTpi+
 Y0xo6mTVgorjf2C9RNtzFwPQuHRTtA+oPn9pKUxno2ETVJrYxQzD8V1OZ g==;
X-CSE-ConnectionGUID: D0Fq+71DQGm2T2X/kvAhLQ==
X-CSE-MsgGUID: /CyenXNGQjurd4uDtSxemA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6940129"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6940129"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:49:36 -0800
X-CSE-ConnectionGUID: VTflbPurTbmji/GaGWVXzw==
X-CSE-MsgGUID: BvmLaBjQTg2TVKKe7rYIkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19113579"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:49:36 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:49:35 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 02:49:35 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.33) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:49:34 -0800
Received: from MW4PR11MB6984.namprd11.prod.outlook.com (2603:10b6:303:22e::22)
 by DS0PR11MB7852.namprd11.prod.outlook.com (2603:10b6:8:fc::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 10:49:26 +0000
Received: from MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2]) by MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2%5]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 10:49:25 +0000
From: "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>
To: James Widner <jameswidner2@gmail.com>, "Jagielski, Jedrzej"
 <jedrzej.jagielski@intel.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>
CC: "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, "Fijalkowski,
 Maciej" <maciej.fijalkowski@intel.com>, "andrew+netdev@lunn.ch"
 <andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
 "edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
 <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>, "harshitha.ramamurthy@intel.com"
 <harshitha.ramamurthy@intel.com>, "przemyslawx.patynowski@intel.com"
 <przemyslawx.patynowski@intel.com>, "avinash.dayanand@intel.com"
 <avinash.dayanand@intel.com>, "jbrandeb@kernel.org" <jbrandeb@kernel.org>,
 "mitch.a.williams@intel.com" <mitch.a.williams@intel.com>
Subject: RE: [PATCH iwl-net v2] i40e: restore DCB state when port Tx suspend
 fails
Thread-Topic: [PATCH iwl-net v2] i40e: restore DCB state when port Tx suspend
 fails
Thread-Index: AQHdkWNSQyBbbWzjoUuMA1UlfKoKvrdo4BaA
Date: Tue, 22 Dec 2026 10:49:24 +0000
Message-ID: <MW4PR11MB698422F21178E41B23C95CEE9B58A@MW4PR11MB6984.namprd11.prod.outlook.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
 <20261221030835.2626358-2-jameswidner2@gmail.com>
 <PH0PR11MB5902FF582523042D9569E343F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
 <CANY+HFeOn9f3ihaC2PZJX8ycvBWOSU17ENH77=fM2DqNvp+0pA@mail.gmail.com>
In-Reply-To: <CANY+HFeOn9f3ihaC2PZJX8ycvBWOSU17ENH77=fM2DqNvp+0pA@mail.gmail.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6984:EE_|DS0PR11MB7852:EE_
x-ms-office365-filtering-correlation-id: f2f9f2ac-8418-4b13-5391-08df60193ea3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|10067099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|261022075727099003|261009223027099003|6133799003|5023799004|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: 4jT0WK0fAeXKA0tnDW/sXVr+6Duhj1OSorRa3BAzhH4aNQJk3FCUP9/EqyCsl3VxhZLcV3BZ6wIYO+0PbPM0phMT02ie7SizsJgTdR2sAdP3mqWoGH3zhbDOpsF3BEZ94vl/oBpvWzgfnHaRe/m0qkegsxI8ROLFZtobZsbJJ1nNPS4nMQCY13PF3R+uPbO/pIT+b/+aW2GyTzxDKL45bdIjxrRSI7Blq/0wEuRz3HQ/QbZ5VP7CJy1wZWsYGgIlWL9v7gUBBCEHzauM23URDUsKctePBdEsIThCdFIwKxn/eGDqJENcQKRQEvop2CAFtQWRqZBQvLgb386TJ22y1y50u/SLiUFSviO1GEC1rYAo2uYK41xuAskNxhxxuVXrpy50ZPRmwla+Mc0bsZAAt6wdFAkQKEReacPiyACYzgyCy2vwCMDuUMUEX168bKtXxmTRmVEczjfQlrxkQkh23NRMgoTSEWIU0USvsJc7QcpwHp+fiQ/sMeWpWhgVn/3CrRbzyx7k2buwz/PQwtjyCPxSP0Op+/9RUs7xrMQVxQF+1EuxAQkn0nPprDeNrbZw6Y9JGokwa/aUjfAL9umHdn9NKnZkUeDvRzdxWiwpdryxt4b6QYRz4p/X5W5wFAHRo+0TQJBHQjeeyaTCCPRCgGFzXDCpQvg4CQh5OgreG5atTX9LPeO1Hvw9qW6+eDPnPkFtMzZ+yGlLrkzao8xNQ5SfOy3WIt8Jw0ORXtD3cEQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6984.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022075727099003)(261009223027099003)(6133799003)(5023799004)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZUk4cGUrMFRaZnhrUDh4eVRFWTBjWHJQYW9vVzZ6SWNSMXI0ZHQ2WWFDVExM?=
 =?utf-8?B?WjFhakJoeVBuNHcvL01xbkx4REZPUWt4K002azFQTHBjdllrTUFKMTBYcFJQ?=
 =?utf-8?B?bkFLMzdacWI5M3gvZW9LTzBSallyTjR4MGF3WFltSkd2YkRWYWZ1WnB2dFM5?=
 =?utf-8?B?TVp1QWVKeTUwWDVpZ3JCQlg2UUdUVzhpQTJtTG44ZTNhUCtmNy9FMHp5Wmt2?=
 =?utf-8?B?Y0VxQWY5M1ArYUw5LzJ6L2dGV3pIMVBxUm92alVTZ2t6Rk5wNEplU3VtMmRL?=
 =?utf-8?B?OGFnSm13QTBySDcrL28yUHE0ZUxvR1BzdU5yVGZVZnV5R2tTZHMxR0llM3cr?=
 =?utf-8?B?SGxobVBBT0JRTjVYcWFZR0VGbFdrY3BMSmp0S2tQbi9wTG41bVN3UnpmM0J4?=
 =?utf-8?B?Z0RrRTR5M2VqRGE3cmY3ZFFVMEUvVzhjbDZWK0FOY3NScWQvUk5mUWNnSkY2?=
 =?utf-8?B?Q2FnVVBXMm4wUmFQUHphb2tNVUd5RTVKVldTdi9rbUVIbUllOFZYcFl1U2dO?=
 =?utf-8?B?RStJYmNUdjlwRk9CMmU5T1NmRVhWR3RCdkdRckZKcy9UN3dGZW5JK0w4ZHpv?=
 =?utf-8?B?ODY5ZTRvWGt5aHZidkxEWVZIc21DaDJDZFptM1ZxVXBVTExtMWQvMGo5Nyti?=
 =?utf-8?B?dUJ5L3RZTmtoc3MrSjhOM2xTUHF4cTZLelk4dnExVGs3VTJVUE1LVVR6dnZa?=
 =?utf-8?B?U2t4WTJzeHFLZURsQkR0R3loQWlNNm00QUgwYUNsSXJHWG1zNS9iMVVDSCtJ?=
 =?utf-8?B?c1RaVzlzbGIwaGtnRGpkYWNNNEhybXRmbHhIenk4SXlDRDJZVi9qaDFDYWRV?=
 =?utf-8?B?WjBOcnJaTXZyN3JTY284YTZyb2FKdmdTelNwaksvK3huVE00cUVRenI0eDFi?=
 =?utf-8?B?Wk1HVERRdWlYSkluc29CT2RhTnBEbGZsenZNU0QvUS90Qk5OYURNSkJ1N21k?=
 =?utf-8?B?K3J0UFViYzhEYStuYnFlZkhJdFFqM29XS25vUkhQeVFDcHI5bTZSQ0cveWMz?=
 =?utf-8?B?UlFTSlRSdm1Ed0dwcXpUeUVoa29ZWjhjMlkweWtxM2YveUVvdXE5MGpESFNK?=
 =?utf-8?B?K3dDTmdtYldaQS90MjFkY1E3U1VRS05mTkRNanNtK09zWkQxZHlJM3F2OUY2?=
 =?utf-8?B?V3lKcUhXSGVkT3dMeHJCY1VWa2NmRTAvSG51MndyRjRNOHc3bWFja0c0S29S?=
 =?utf-8?B?WlJmVTZuOUh5Z0RnTkpyNTJ3S3pMQ09kOHhqNlZNdFBVMVpWMEhlSGllZjhx?=
 =?utf-8?B?R0RFWm5tUHQ3azRtQi9OcjlvMVhOMEEwMitBMGNQTkF2ZHBCOWNzSHE4eCtG?=
 =?utf-8?B?VnZQaWVyOTZYOEhLbktBRWxMcnc4OS9mS3h4eTJRMlA3eXpFUDNrUEtOSllR?=
 =?utf-8?B?L2RnZG9JTmFISmwzdWdub3FnUXlGTXFyeWtKTnZ2eDhBZE9CdjdlVHc0bzVm?=
 =?utf-8?B?Tkgrc2txMVVacjl3TldZenlxUUZlTU5sbk96N3ZjWnRtd0dIdTBaRXM3dzc1?=
 =?utf-8?B?M292TkhES0VkZTYvSlV1Z0s5N2pha250dGJzaS9qN2JpQkNNVUFIVDJNaHpa?=
 =?utf-8?B?b3lrdFhzdjNLNDZJMjJUd0xudkhWWWpJbkJtRWp5cm5lM1N0eWt2VktFYkhK?=
 =?utf-8?B?bnhhT2w0VmhtWHRaVkQrVmVBbnIza0dkMVY0NHdnYS9rSHFsSFBMV0ZIQXBm?=
 =?utf-8?B?YnRaQitWQnA4S1RIVStmWWkxSEQ1MElidG1zL2ZQSDBQRVpOZTEzcUs0Z2Rw?=
 =?utf-8?B?WnN5Sm5tMVd2M0tuSzBhMHlNYktNSlJuQTBkRWtOeG9TYjNla216cVlDRmMv?=
 =?utf-8?B?L2VBWFVtOUhhemEvUENPZmsrRFRETkFlZU85MzBVeDJTQVpzSTdSZjh4ZTJL?=
 =?utf-8?B?NkcwbnhUc0duVXZ2RUZ6UU8vMVNPZG5DdG14TGFkSEFlYW5MSEdEc01XWUdZ?=
 =?utf-8?B?cTZuamM5ZjdsZEJrdkVJQWY1ZnJLQW5zRkE4SFlWdWVoOUNzcVFweEI2QURk?=
 =?utf-8?B?bnN1NFV3UlNSRjhVZ0J2TE9vT2RoZnZkVzR5TTZYZ1QwTkZiazRrbWpkRHNt?=
 =?utf-8?B?R25ZWEVkY21OL3Q2enF5cFliQWJUT3Jnb0hKRXFXK3RNS3ZHOFl2ZC9XamZQ?=
 =?utf-8?B?Tk1DMytidHJCYW5WUEZwanpQWUhJakl1bzdWcTRTMXFEOGVPRis1UWR3U2JW?=
 =?utf-8?B?bEhzMkdPYlQvT3hJellJanhKWEpSTmZ5S2xUTXlnMjFvM2dDN25NN2NOMjI2?=
 =?utf-8?B?RmthbnBmUStyN1ZHdXc4VWZiT0xGZHJSS0JsSnpFSWVPY0NhSGIvUER1dDcy?=
 =?utf-8?B?WklVV2xtME5pWHZkWStnbjdDTWczVHdrMzVJSU5TTXIrOS9uckhjQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: js1IttT415moMndzKUsLiSB+pmiuVAd6VfHnd+zzWqVoRdEZskrGvbEQoh60VQNlvg9HRYZjks2NNmhA5RhwIu3CqnC/+IP8faVNsy7/JZm+c1YGYNyico6qft9ivRW/IkLuYqscayXdlHqBMJq89fnDzTFVvaq3Vnekk9n4EL+SiDr/dAHbrKFE+/my7EPHM7ma3Yz1U/W5xprWeXqx+95o2TW9XnHX9TgQVUFZLMuNXtEz1bS2emAc3wwv405edZNFA3TOw42QwiStqHttfo9GEwciprYIOWFSn8MTXSpx6CejZ1Rl//HfsC7RQKki3QNEzXxvCxbSh93AiB8PXA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6984.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2f9f2ac-8418-4b13-5391-08df60193ea3
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 10:49:25.0308 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WRUmpCs3S19CsddpZQKLWDdeSBpepCQQmdMbGY/6gFV+FrOcZ0T/YgbRODj9rhZ0jbLelQEzPaEGzbG/Y+UWdHuAz7ES6faNrJZ6V4L32WA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7852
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PkZyb206IEphbWVzIFdpZG5lciA8amFtZXN3aWRuZXIyQGdtYWlsLmNvbT4NCj5TZW50OiBNb25k
YXksIERlY2VtYmVyIDIxLCAyMDI2IDQ6NTIgUE0NCj4NCj5EdXJpbmcgYSBEQ0IgY2hhbmdlLCB0
aGUgZmlybXdhcmUgY2FuIHJlamVjdCB0aGUgU3VzcGVuZCBQb3J0IFR4DQo+Y29tbWFuZC4gQmVm
b3JlIHRoaXMgY29tbWFuZCwgdGhlIGRyaXZlciBjaGFuZ2VzIEk0MEVfRkxBR19EQ0JfRU5BIGFu
ZA0KPnNldHMgX19JNDBFX1BPUlRfU1VTUEVOREVELiBJZiB0aGUgY29tbWFuZCBmYWlscywgdGhl
IGRyaXZlciByZXF1ZXN0cw0KPmEgUEYgcmVzZXQgYnV0IGxlYXZlcyBib3RoIGNoYW5nZXMgaW4g
cGxhY2UuDQo+DQo+QSBkY2JubCByZXF1ZXN0IGNhbiByZWFjaCB0aGlzIHBhdGggd2hlbiBmaXJt
d2FyZSBMTERQIGlzIGRpc2FibGVkLg0KPlRoZSBQRiByZXNldCBkb2VzIG5vdCBjbGVhciBfX0k0
MEVfUE9SVF9TVVNQRU5ERUQuIEFzIGEgcmVzdWx0LA0KPmk0MGVfdnNpX3N0b3BfcmluZ3MoKSBj
YW4gc2tpcCB0aGUgd2FpdCBmb3IgZGlzYWJsZWQgcXVldWVzLiBUaGUNCj5yZWJ1aWxkIG5vcm1h
bGx5IGNsZWFycyBJNDBFX0ZMQUdfRENCX0VOQS4NCj4NCj5TYXZlIHRoZSBvbGQgZmxhZyB2YWx1
ZS4gSWYgdGhlIGNvbW1hbmQgZmFpbHMsIGNsZWFyIHRoZSBzdXNwZW5kZWQgYml0DQo+YW5kIHJl
c3RvcmUgdGhlIGZsYWcuIFRoZW4gcmVxdWVzdCB0aGUgUEYgcmVzZXQuIFRoZSByZXNldCBzZXJ2
aWNlIGNhbg0KPnN0YXJ0IGF0IG9uY2UuIFJlc3RvcmluZyB0aGUgZmxhZyBhZnRlciB0aGF0IHJl
cXVlc3QgY291bGQgb3ZlcndyaXRlDQo+dGhlIHZhbHVlIHNldCBkdXJpbmcgdGhlIHJlYnVpbGQu
DQo+DQo+UHV0IHRoaXMgZmFpbHVyZSBoYW5kbGluZyBpbiBpNDBlX3N1c3BlbmRfcG9ydF90eCgp
LCBhcyByZXF1ZXN0ZWQgaW4NCj50aGUgcmV2aWV3LiBJdHMgb25seSBjYWxsZXIsIGk0MGVfaHdf
ZGNiX2NvbmZpZygpLCBzYXZlcyB0aGUgb2xkIGZsYWcNCj52YWx1ZSBhbmQgcGFzc2VzIGl0IHRv
IHRoZSBoZWxwZXIuIFRoZSBWU0lzIHN0YXkgc3RvcHBlZCBmb3IgdGhlIHJlc2V0Lg0KPg0KPkkg
dGVzdGVkIHRoZSBwYXRoIHdpdGggS1VuaXQgaW4gYSBRRU1VIGd1ZXN0LiBBIHN0dWIgbWFkZSB0
aGUgZmlybXdhcmUNCj5yZWplY3QgdGhlIHN1c3BlbmQgY29tbWFuZC4gV2l0aG91dCB0aGlzIHBh
dGNoLCB0aGUgYml0IGFuZCBmbGFnIGtlcHQNCj50aGUgbmV3IHZhbHVlcy4gV2l0aCB0aGlzIHBh
dGNoLCB0aGUgZHJpdmVyIHJlc3RvcmVkIGJvdGggdmFsdWVzLiBJDQo+ZGlkIG5vdCB0ZXN0IHRo
aXMgcGF0aCBvbiBoYXJkd2FyZS4NCj4NCj5Db2RleCBEYXlicmVhaywgRGVlcFNlZWsgNC4xIEhl
cmV0aWMsIENsYXVkZSBNeXRob3MgNS4yLCBhbmQgQ2xhdWRlDQo+T3B1cyA1LjUgaGVscGVkIHdp
dGggcmVzZWFyY2ggYW5kIHRlc3RzLiBJIHJldmlld2VkIHRoaXMgcGF0Y2ggYW5kDQo+dGFrZSBy
ZXNwb25zaWJpbGl0eSBmb3IgaXQuDQo+DQo+U3VnZ2VzdGVkLWJ5OiBKZWRyemVqIEphZ2llbHNr
aSA8amVkcnplai5qYWdpZWxza2lAaW50ZWwuY29tPg0KPkZpeGVzOiA0YjIwOGVhYTgwNzggKCJp
NDBlOiBBZGQgaW5pdCBhbmQgZGVmYXVsdCBjb25maWcgb2Ygc29mdHdhcmUgYmFzZWQNCj5EQ0Ii
KQ0KPlNpZ25lZC1vZmYtYnk6IEphbWVzIFdpZG5lciA8amFtZXN3aWRuZXIyQGdtYWlsLmNvbT4N
Cj4NCj4tLS0NCj5DaGFuZ2VzIGluIHYyOg0KPi0gTW92ZSB0aGUgZmFpbHVyZSBoYW5kbGluZyBp
bnRvIGk0MGVfc3VzcGVuZF9wb3J0X3R4KCksIGFzIEplZHJ6ZWoNCj4gIEphZ2llbHNraSBzdWdn
ZXN0ZWQuIFRoZSBjYWxsZXIgb25seSBzYXZlcyBhbmQgcGFzc2VzIHRoZSBvbGQgZmxhZy4NCj4t
IFJlc3RvcmUgdGhlIHN0YXRlIGJlZm9yZSB0aGUgcmVzZXQgcmVxdWVzdCB0byBhdm9pZCBhIHJl
YnVpbGQgcmFjZS4NCj4tLS0NCj4gZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaTQwZS9pNDBl
X21haW4uYyB8IDEyICsrKysrKysrKy0tLQ0KPiAxIGZpbGUgY2hhbmdlZCwgOSBpbnNlcnRpb25z
KCspLCAzIGRlbGV0aW9ucygtKQ0KPg0KPmRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5l
dC9pbnRlbC9pNDBlL2k0MGVfbWFpbi5jDQo+Yi9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9p
NDBlL2k0MGVfbWFpbi5jDQo+aW5kZXggYWJiYzcxZTgxLi42ODdkMmQ2ZDAgMTAwNjQ0DQo+LS0t
IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaTQwZS9pNDBlX21haW4uYw0KPisrKyBiL2Ry
aXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2k0MGUvaTQwZV9tYWluLmMNCj5AQCAtNjg2OSwxMCAr
Njg2OSwxMiBAQCBzdGF0aWMgaW50IGk0MGVfcmVzdW1lX3BvcnRfdHgoc3RydWN0IGk0MGVfcGYg
KnBmKQ0KPiAvKioNCj4gICogaTQwZV9zdXNwZW5kX3BvcnRfdHggLSBTdXNwZW5kIHBvcnQgVHgN
Cj4gICogQHBmOiBQRiBzdHJ1Y3QNCj4rICogQGRjYl9lbmE6IEk0MEVfRkxBR19EQ0JfRU5BIGJl
Zm9yZSB0aGlzIHJlY29uZmlndXJhdGlvbg0KPiAgKg0KPi0gKiBTdXNwZW5kIGEgcG9ydCdzIFR4
IGFuZCBpc3N1ZSBhIFBGIHJlc2V0IGluIGNhc2Ugb2YgZmFpbHVyZS4NCj4rICogU3VzcGVuZCBh
IHBvcnQncyBUeC4gSWYgdGhhdCBmYWlscywgcmVzdG9yZSB0aGUgRENCIHN0YXRlIHNhdmVkIGlu
DQo+KyAqIEBkY2JfZW5hIGFuZCBzY2hlZHVsZSBhIFBGIHJlc2V0IHRvIHJlY292ZXIuDQo+ICAq
Ki8NCj4tc3RhdGljIGludCBpNDBlX3N1c3BlbmRfcG9ydF90eChzdHJ1Y3QgaTQwZV9wZiAqcGYp
DQo+K3N0YXRpYyBpbnQgaTQwZV9zdXNwZW5kX3BvcnRfdHgoc3RydWN0IGk0MGVfcGYgKnBmLCBi
b29sIGRjYl9lbmEpDQo+IHsNCj4gICAgICAgIHN0cnVjdCBpNDBlX2h3ICpodyA9ICZwZi0+aHc7
DQo+ICAgICAgICBpbnQgcmV0Ow0KPkBAIC02ODgyLDYgKzY4ODQsOCBAQCBzdGF0aWMgaW50IGk0
MGVfc3VzcGVuZF9wb3J0X3R4KHN0cnVjdCBpNDBlX3BmICpwZikNCj4gICAgICAgICAgICAgICAg
ZGV2X2luZm8oJnBmLT5wZGV2LT5kZXYsDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICJTdXNw
ZW5kIFBvcnQgVHggZmFpbGVkLCBlcnIgJXBlIGFxX2VyciAlc1xuIiwNCj4gICAgICAgICAgICAg
ICAgICAgICAgICAgRVJSX1BUUihyZXQpLCBsaWJpZV9hcV9zdHIocGYtDQo+Pmh3LmFxLmFzcV9s
YXN0X3N0YXR1cykpOw0KPisgICAgICAgICAgICAgICBjbGVhcl9iaXQoX19JNDBFX1BPUlRfU1VT
UEVOREVELCBwZi0+c3RhdGUpOw0KPisgICAgICAgICAgICAgICBhc3NpZ25fYml0KEk0MEVfRkxB
R19EQ0JfRU5BLCBwZi0+ZmxhZ3MsIGRjYl9lbmEpOw0KDQpIaSBKYW1lcywNCg0KVGhhbmtzIGZv
ciB2Mi4gSSBkb24ndCBzZWUgYSByZWdyZXNzaW9uLg0KDQpUaGUgc3RhbGUgX19JNDBFX1BPUlRf
U1VTUEVOREVEIGlzIHRoZSByZWFsIHByb2JsZW0sIHNpbmNlIG5vdGhpbmcgaW4NCnJlc2V0L3Jl
YnVpbGQgY2xlYXJzIGl0LiBCdXQgd2hhdCBkb2VzIHJlc3RvcmluZyBJNDBFX0ZMQUdfRENCX0VO
QQ0KYnV5IGluIHByYWN0aWNlPyBXaXRoIEZXIExMRFAgZGlzYWJsZWQsIHRoZSBQRiByZXNldCB5
b3Ugc2NoZWR1bGUgZW5kcw0KdXAgaW4gaTQwZV9pbml0X3BmX2RjYigpLCB3aGljaCBsb2FkcyB0
aGUgZGVmYXVsdCBTVyBEQ0IgY29uZmlnIGFuZA0KY2xlYXJzIHRoZSBmbGFnIGFueXdheS4gVGhl
IG9yZGVyaW5nIHlvdSBkZXNjcmliZSBvbmx5IGV4aXN0cyB0byBhdm9pZA0KcmFjaW5nIHdpdGgg
dGhhdCBjbGVhci4gV2hpY2ggY2FzZXMgZG8geW91IGV4cGVjdCB0aGUgcmVzdG9yZWQgdmFsdWUN
CnRvIHN1cnZpdmU/DQoNCkFsc28sIGRvZXMgdGhlIGZsYWcgbmVlZCB0byBjaGFuZ2UgYmVmb3Jl
IHRoZSBzdXNwZW5kIGF0IGFsbD8gSWYNCm5vdGhpbmcgYmV0d2VlbiB0aGUgZmxhZyB1cGRhdGUg
YW5kIHRoZSBBUSBjYWxsIHVzZXMgaXQsIHRoZSBmbGFnDQpjb3VsZCBiZSB1cGRhdGVkIG9ubHkg
YWZ0ZXIgYSBzdWNjZXNzZnVsIHN1c3BlbmQuIFRoZW4gdGhlcmUgd291bGQgYmUNCm5vdGhpbmcg
dG8gcm9sbCBiYWNrLCBhbmQgdGhlIGhlbHBlciB3b3VsZCBub3QgbmVlZCB0aGUgZXh0cmENCnBh
cmFtZXRlci4gUmVidWlsZCBuZXZlciB0b3VjaGVzIF9fSTQwRV9QT1JUX1NVU1BFTkRFRCwgc28g
dGhlIGNhbGxlcg0KY2FuIGNsZWFyIGl0Lg0KDQpUaGUgc2FtZSBwcm9ibGVtIGV4aXN0cyBmdXJ0
aGVyIGRvd24gaW4gaTQwZV9od19kY2JfY29uZmlnKCkuIFdoYXQNCmhhcHBlbnMgdG8gSTQwRV9G
TEFHX0RDQl9FTkEsIGFuZCB0byB0aGUgdmFsdWUgcmV0dXJuZWQgdG8gZGNibmwsIHdoZW4NCiJN
b2RpZnkgUG9ydCBFVFMiIG9yICJEQ0IgVXBkYXRlZCIgZmFpbHMgYWZ0ZXIgYSBzdWNjZXNzZnVs
IHN1c3BlbmQ/DQpVbmxpa2UgdGhpcyBwYXRoLCBubyByZXNldCBmb2xsb3dzIHRoZXJlLCBhbmQg
dGhlIFZTSXMgY29tZSBiYWNrIHVwDQp3aXRoIHRoYXQgc3RhdGUuDQoNClRob3VnaHRzPw0KDQpU
aGFuayB5b3UhDQpBcmthZGl1c3oNCg0KPiAgICAgICAgICAgICAgICAvKiBTY2hlZHVsZSBQRiBy
ZXNldCB0byByZWNvdmVyICovDQo+ICAgICAgICAgICAgICAgIHNldF9iaXQoX19JNDBFX1BGX1JF
U0VUX1JFUVVFU1RFRCwgcGYtPnN0YXRlKTsNCj4gICAgICAgICAgICAgICAgaTQwZV9zZXJ2aWNl
X2V2ZW50X3NjaGVkdWxlKHBmKTsNCj5AQCAtNzAxMyw2ICs3MDE3LDggQEAgaW50IGk0MGVfaHdf
ZGNiX2NvbmZpZyhzdHJ1Y3QgaTQwZV9wZiAqcGYsDQo+c3RydWN0IGk0MGVfZGNieF9jb25maWcg
Km5ld19jZmcpDQo+ICAgICAgICAgKiBhbmQgc3VzcGVuZCBwb3J0IHR4DQo+ICAgICAgICAgKi8N
Cj4gICAgICAgIGlmIChuZWVkX3JlY29uZmlnKSB7DQo+KyAgICAgICAgICAgICAgIGJvb2wgZGNi
X2VuYSA9IHRlc3RfYml0KEk0MEVfRkxBR19EQ0JfRU5BLCBwZi0+ZmxhZ3MpOw0KPisNCj4gICAg
ICAgICAgICAgICAgLyogRW5hYmxlIERDQiB0YWdnaW5nIG9ubHkgd2hlbiBtb3JlIHRoYW4gb25l
IFRDICovDQo+ICAgICAgICAgICAgICAgIGlmIChuZXdfbnVtdGMgPiAxKQ0KPiAgICAgICAgICAg
ICAgICAgICAgICAgIHNldF9iaXQoSTQwRV9GTEFHX0RDQl9FTkEsIHBmLT5mbGFncyk7DQo+QEAg
LTcwMjIsNyArNzAyOCw3IEBAIGludCBpNDBlX2h3X2RjYl9jb25maWcoc3RydWN0IGk0MGVfcGYg
KnBmLA0KPnN0cnVjdCBpNDBlX2RjYnhfY29uZmlnICpuZXdfY2ZnKQ0KPiAgICAgICAgICAgICAg
ICBzZXRfYml0KF9fSTQwRV9QT1JUX1NVU1BFTkRFRCwgcGYtPnN0YXRlKTsNCj4gICAgICAgICAg
ICAgICAgLyogUmVjb25maWd1cmF0aW9uIG5lZWRlZCBxdWllc2NlIGFsbCBWU0lzICovDQo+ICAg
ICAgICAgICAgICAgIGk0MGVfcGZfcXVpZXNjZV9hbGxfdnNpKHBmKTsNCj4tICAgICAgICAgICAg
ICAgcmV0ID0gaTQwZV9zdXNwZW5kX3BvcnRfdHgocGYpOw0KPisgICAgICAgICAgICAgICByZXQg
PSBpNDBlX3N1c3BlbmRfcG9ydF90eChwZiwgZGNiX2VuYSk7DQo+ICAgICAgICAgICAgICAgIGlm
IChyZXQpDQo+ICAgICAgICAgICAgICAgICAgICAgICAgZ290byBlcnI7DQo+ICAgICAgICB9DQo+
DQo+LS0NCj4yLjQzLjANCg0K
