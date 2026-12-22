Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD7D606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 08:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VoOzdfQ9;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n3Do4zGh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 191AB40541;
	Tue, 22 Dec 2026 08:44:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NH6z5qDqHrvN; Tue, 22 Dec 2026 08:44:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 68A0440519
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797929046;
	b=iwWDxvCXrJckObJnDpx5LBMUfU4ofLZ5IPfDdFLUPrmbmA1x+dNoZ8ACjHsuXcqvxSu8
	 jf6Hipa7AnyajioP4fK23kY4Si18a+dFiNHI9KAMSyDwdLaMtx+QXueMAe3ohyj8/+XFs
	 pYX10sbdIDGRxy2Lqd7WGoUefvRqkclKoTc6kKidjapoUlDASBkbnxLsnr5tbFcAi7avu
	 C5hcl3fpdoEjVEgzDOVb73oplU0osyLhJZbOseC/nsg3FulqFVt0mziW1TrNhVU7y1Daq
	 9fJml2Kv/q3gr9IyySrgHnwgruUsuRPU3Dj1NwBz1TjHK44CYdVyEZFD41ZHTH+S2Mw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797929046;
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
	bh=1/QfUIOUQJA/0EI6BN9NC9xLBCR3mKx0XEFVYmy0ydA=;
	b=MPgL2s8RzBEUQxc2zZL4ZrPh1y05ReJVWkqp1fWkxmz3S6P/azWzVuHSH3gFgK3H1/tW
	 oXTcon2wigkj23S+t6QGO7wHNGVg/x7UCBAKXrf6s/m/Ls1t+m7XXhtnd9vk1mo94xA8g
	 6/Prf4k6yxGOh/bUk+tryjHhWbHRkL7GfJ1Z8AS+hCYwHjyjcCTei6+5coTKng/Oo9JT/
	 9lAT0WX2lXGIlSqQNrNJm3MjolRKyVyYemof5dNEUhF3Zfrcn9g4i+k9O3ZGJVi8mYFx5
	 4OL2gDgtW0cqJMYdBq4/+0DXW1m22UTzMaoL/akUJmjR65XgZyiiKJQj2xw8eYdj/BA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797929046;
	bh=1/QfUIOUQJA/0EI6BN9NC9xLBCR3mKx0XEFVYmy0ydA=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VoOzdfQ9WR0PFHReih2V8r/2wnZELNa4QxShfF9ymB/+/33H0PynMAEdFnlPPTF6d
	 o7Z13rmUn4gsS4sAuBjwH97gqVyAmGWBIherKP68r8khAQ1LAIBxxr/hvSdjhpzSrG
	 neH/AOdjrgz2UID9ZKqot7AJxt6pWbP+ie+DOQJuqG2d8FFatPRqVOrq7DqQSiMYx9
	 OxoYVUY51qjS46hkI+qv5F5i9DkJlnLnyNfd/GP9USbMcl/vg8KUDqYD0xYZ+v2Dv1
	 lBrDOcIM1zNKPu0lSxQ8ptWefycXShnMRN9e0Jhnz/fe1R8TYTANP6eO4g5D/LHGlC
	 6VhbkOeriFSdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 68A0440519;
	Tue, 22 Dec 2026 08:44:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CA2131A6
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 08:44:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AD2F480DBC
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 08:44:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kOGOmb1Y8Lof for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 08:44:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B28B580D77
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=n3Do4zGh
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B28B580D77
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 08:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797929044; x=1829465044;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=1/QfUIOUQJA/0EI6BN9NC9xLBCR3mKx0XEFVYmy0ydA=;
 b=n3Do4zGhb9Cr4FKwmNDVwUzJCklqSrxiJ0JjKOc38T6eTVsTbAc1Vt0M
 qRRMompVWuX8uqTcYv31aWrcrZ+BDjB3nlUJ6xflAm3IueRlg1Q2Ovzbk
 +kkygbCLt1/x8D6vr543kFl3ArUpGgxFn5OFPjoO5n8MG94OdNxm03BoS
 4CdcUVjsSJxbWZnSbgoDxYGiZ1GAZdtUpkP98sAfPzAIv3mNbG3aQlSDJ
 UwINfym9T87TRrzlU26qO2gN4fF8Y9UIOBPOA6pEHQ1ft0yTICwR3GrIb
 jR15lXXBclPAPJOmaBqwjxzPz73ipPNJuXBc/oEfs3FDB7SdhQY7gA+P6 w==;
X-CSE-ConnectionGUID: bN6ex590TM6GlupqunDErQ==
X-CSE-MsgGUID: OW6v33osQLSO2L2BAk6+QQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947935"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6947935"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 00:44:03 -0800
X-CSE-ConnectionGUID: t4/4fHeKQzaYcNgKtNzqCw==
X-CSE-MsgGUID: +n766Dt7TYGTqKz20NPqyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18901099"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 00:44:02 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 00:44:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 00:44:01 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.0) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 00:44:00 -0800
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by PH3PPFA061B3868.namprd11.prod.outlook.com (2603:10b6:518:1::d3d)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:43:52 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0731.005; Tue, 22 Dec 2026
 08:43:52 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: James Widner <jameswidner2@gmail.com>
CC: "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>, 
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>, "Kubalewski, Arkadiusz"
 <arkadiusz.kubalewski@intel.com>, Harshitha Ramamurthy
 <harshitha.ramamurthy@intel.com>, Przemyslaw Patynowski
 <przemyslawx.patynowski@intel.com>, Avinash Dayanand
 <avinash.dayanand@intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>, "Mitch
 Williams" <mitch.a.williams@intel.com>
Subject: RE: [PATCH iwl-net 2/5] i40e: clear ring channel pointers when
 macvlan setup fails
Thread-Topic: [PATCH iwl-net 2/5] i40e: clear ring channel pointers when
 macvlan setup fails
Thread-Index: AQHdkPikQRWOS2EFyUmWzt8ApPPFb7dnO29AgABSiACAATD6cA==
Date: Tue, 22 Dec 2026 08:43:52 +0000
Message-ID: <PH0PR11MB59028188DDC95CC129422404F058A@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
 <20261221030835.2626358-3-jameswidner2@gmail.com>
 <PH0PR11MB590281A7D997EA99465B1C84F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
 <CANY+HFeByHQvwOAM0irh5-ySBzE3Sfr3b+5VGEXyN-79n4xJLw@mail.gmail.com>
In-Reply-To: <CANY+HFeByHQvwOAM0irh5-ySBzE3Sfr3b+5VGEXyN-79n4xJLw@mail.gmail.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|PH3PPFA061B3868:EE_
x-ms-office365-filtering-correlation-id: 7e7a5682-7573-4458-0320-08df6007b4c2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|38070700021|10067099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: 9X5+3E155dmi26PeDIe8srI9ChS0FE/Qtg1JdZm+WruVCE/QNCq6zFNXSno3m5/mfU0YY4oIWuOWVxfHOGDoZR+UMB9/kHcWkGA+HBbt0UAix8sckwRelN+2MDAcbbNG8j3Qg4vhVcCdmE76ZsstHm7Av9UTch0YSHdBuDurIYpaG24ta1YgaZ/Q7lyHgxvI/rU59ZBE8q4kvN+ylCtjkbMMvMlL1oxi4mlAH0luv381mOc/ShaKwWfYIQgBmhz/S7Lafy0xXkRbddBg2Wf2h4sZg4dxXwkaUmB0RvgJfbQcHCialZX0tO+6OOml8ycg5Z9GuMQwDdaoOBImaprM7X6D42vxF54C8lmVEBByTl538wkPt7QAkenD0JfTB4otFn93s3tO1WZyqiZMxfd9Re+XzucUVvd7zTTlhhk+GQukhys7vuXkm5hlZCWv+wnvqVUKMJ2nrSh6F1s8xxKPFve0v6rS3tmL1m4N96thCl3m8gKcdnuq9uEWNn/Pu7s620CuTeEF9On8UfRlp0X1nCvXPMPurRK9Bth7R+1ISdyD7xkmG8MO/VrX8I2+NokkvourqEYWcBkFG1yP3NZ5Vb1yi0CMXxgzTZMhIgb2xwLM6noXjFTUGTfEKMtBHNw8r/hlHFzwQo5NaGBeJ4i5iy1an0kPxpc3NG73+G56YbuMbTuYT7qp1eEuu2rA59Mh/cAKusOSLAcU7NHnJUs+vORVfAVRs4SuHbqqz3ypWBY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bXVjdFZ0MDNRK1h5WE1uTEtTNWhEbXI4dmNIS1Rkb0E4S3FndVMxWlZwMUpW?=
 =?utf-8?B?VFpYL2F2YkpjbVVkR01QMG9JeFY1RjZpVkdUUzdTbjF1Y1dnVE5LeDJ0b1h6?=
 =?utf-8?B?Nlp6VnQ0c0x2OEVuNlBjNlZmQU9sb09jdWYzcjdsSE1Bd1hpWGhqOXdaNXNw?=
 =?utf-8?B?dzJodjJFUFNuTE5aclh3aEZQKzgvUHZQVmlTT3Q1ZWdDUi9UVVQ3WTFaVFdk?=
 =?utf-8?B?T3RLYzU3VUhLcFJhaHlualR2Y2hVWGFjeVcrdm9QSVV1MjFlTW1NbmlYanM1?=
 =?utf-8?B?SmtjWWhtVE1TbGVlVjBpMXZZQlRiOFhvYit6bHdMb0p0OTVMcXF4VmR0c1Rl?=
 =?utf-8?B?WlFtSmdxbVJwcFNoSEdsbzJRVThyUjFkY1liL3pldk80QlVNdGl0Y2RSdm04?=
 =?utf-8?B?NUZnWXhKajBRNFFkZXdPMHM4aEYyNVZ6Si9xVEdTN2JXSlI1OG9TQXlIMWJ0?=
 =?utf-8?B?QjV2WmMvZmhoKzBEUS9aWlJiay9PVmdNOSsybVJ4Nnp4LzhQTjJ4R0JQYVhq?=
 =?utf-8?B?SGNyaXYwZ040YTBPQ1lyNjNoKzBkdEp6K3BaN1lXVFRpd1d0bVNYYmdBRU1j?=
 =?utf-8?B?blVrOXZudzdrWk81eVYxRTU3cXpPZ1pydWtMcElSajR5a3JpNDNyT2lGdHVH?=
 =?utf-8?B?SHVpK2R0RGZ4Zk9hcm0ydlpRWHpXQ1p3amRSUEZMQm1XZVY2YlJBVHhhbVJT?=
 =?utf-8?B?ZktQU0pEclF4QmkzUU9iVEtwcDBNUE1hWThFYUZtRDJ0N2FKZ0c2dkppd0NW?=
 =?utf-8?B?eTBIM1pUaHJkdEQyaFU0ZGxucittaUh3YTRxTXdmcFNkRGZDSjZldGtOeUU0?=
 =?utf-8?B?bjBRTHpmVlpvWERiWnRqYUNLbTZNOEtZL1EzOTFCSkFFaitoWnVlZndtNUJ1?=
 =?utf-8?B?OWZzR0N1M0JsSUVENk5sNTE5eTdCTUhQUVJxVGc3ZnFKY1RFMnJjeFRSbmxR?=
 =?utf-8?B?SjFWcTd5OC9TWFVIMTgrend1UE1udkFIS01PNG1wN1pQbis1alEyYitjNkpn?=
 =?utf-8?B?dkhFM3FKY3dranJOQjhiZmFLZmdaNktrNTdtTDVRT2FQTHNBcnlWVzJLYlpT?=
 =?utf-8?B?VjYzbDFkZEhNUVovOEkwTGZ4VTVLc2IwUTVRUW1sRkYyMWMvQm9mY0VVWWxh?=
 =?utf-8?B?dGJxWkNES1FZNFZWTDZRbit5MWE1WTZmYVNmNmhWZjVvSVpudm1RWHR6ZVRC?=
 =?utf-8?B?Q2lpeGlDRWpxQ1BUNURJVFhQQXNHZUtYNHdoUVU4MHFTQ0J5QmVITkgzTW84?=
 =?utf-8?B?aG9pWVJ4ZFZPVDFoc25sWjdTRlpMdU1Lb2Rab2RlVFVJUHhpQ2djZW9xbTRn?=
 =?utf-8?B?RlR2QmR0b1h3VHFwelhJQWZVZ2Y5NGQzTzhuSHJPOUhQY1l2S1JyYUZjNHBr?=
 =?utf-8?B?ZWxwUWVQdkdMcmRwNmliM0l1emJvV3Y0Y3k0dGlYS2RGYml2ZEtPMEU3Ky92?=
 =?utf-8?B?bncxL3V2UjlvWmhubGRBYVFMQWZzYTRIREtGNFBHam9CcTZ5QUpaUWVUSGcz?=
 =?utf-8?B?Vks0d290WVFJYVFEaDI3MUdsVnJnQTl0d2Q1S1hnU2hieEVnaW4rK2pTd2hJ?=
 =?utf-8?B?NzRnMkV0eVozZFl2dkllejVsVGN4UERCcVZxaVdxSWtCWVhsc1BENU8wU0dV?=
 =?utf-8?B?VWlSZndHNTJLM1ppb1dORE9paUNuclBOZTk0c1RkQ1RuT2JPTVE2cHVQYTVj?=
 =?utf-8?B?TlFzS2FNMW9BZGt1c0NUSlpFMDBxeUIramNWbkJzSFR2MjhwN0hoUlNpMGJ0?=
 =?utf-8?B?UWRoUDZGaE1sUjNXMjRRNkhaMUs4aTdwWlg1d1p1ZHN1UmtjaWpRUk9Ba1NB?=
 =?utf-8?B?TWRTeU1ISktpSTgxcjF1ZEw4QTc2bDNjbHRoRTNLUTRSMVVOKzY5amQyeWMw?=
 =?utf-8?B?bXEyVWpTQnh6MEtOT0I3L3dEWTRxRmNGVGx4Mm9CWTcvb3BSZlZTdFZlV3cv?=
 =?utf-8?B?OVpzKzZzM0c4K1dqam5wYzMybkMrN3lCMXRXTmVVcnpRamdEUmY4Mm9MQWh6?=
 =?utf-8?B?bzg0VTFoeUVIUHNHWnBGQUpWa1NIbkxkdDZnREhIS2lCN3huMjkrQXU1dHky?=
 =?utf-8?B?R2YrN1lWTGZ3bk03UFV5QTc0RFNrcDRvYUZVd1ZreWMwQ0RjUkhlV25KMXQw?=
 =?utf-8?B?RHVCSUI1eDlydERnL1ZuNWVnTDUxQUNwejZCdUJCWTZQbDdSeEFYWlZqR2I3?=
 =?utf-8?B?T2NJc0JheENKN0FJY2NIQWZwaVpBRFl3Q2hQdDRwdHZybkpZR1BoR0FON0Er?=
 =?utf-8?B?Zlc1RGZyWXJPVkdEbEZFeXZpK05qQ01xYUJBdHlJVzZzUWI0ZHFNUmprR1VF?=
 =?utf-8?B?L29RTitTcTV5Y2l6b3JieURYWm1xZ3lZeS9zSnhycE9SZThzTUtuZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: BdtUXCuOFH/3oTMZ50a8Zzo3sCwtw1mEuefzVoRLUcnqatBNfHqYM4VKAvKUed0WFFm1ekwGge+Er5OjPwOkjE/6exSiKBmoQRy9zXT/pR5sY57RON+D8kjX2K/Q5qWmw24bvQxgTUKKleHujorr8lpxVqu7T8lClPuRkh3yMZVoUgzzuiaDcCXx/9MbJVLjfY/xvQQ8CqTwGMdJ+xECo2FBiVyeLfUncF62snzljKJA/bt1R4xDD434uqOeLol3Bu30ndaEsNzwxudV61ofVhvfajR8MHpsavCTysyBIm1GuA9/FCWUMhPNclJkhOj6kisLllBljpJz2khuvw43Mg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e7a5682-7573-4458-0320-08df6007b4c2
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 08:43:52.3047 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zdMqL3DL5VkwoAxYnNyiEjwOAtzmUXXHArjrHPmBqdVbGrWbAjzJawKZ83FjR7R6b2Ytuv95qprm2NP5daFS9gjCmhtd3ZF7fjtWXybVODk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFA061B3868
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogSmFtZXMgV2lkbmVyIDxqYW1lc3dpZG5lcjJAZ21haWwuY29tPiANClNlbnQ6IE1vbmRh
eSwgRGVjZW1iZXIgMjEsIDIwMjYgMzozMSBQTQ0KDQo+WWVzLiBJIHJlcHJvZHVjZWQgdGhlIGZh
dWx0IHdpdGggYSBwaHlzaWNhbCBYNzEwIHBvcnQgcGFzc2VkIHRocm91Z2gNCj50byBhIEtBU0FO
IGd1ZXN0LiBJIHVzZWQgYSB0ZXN0IGhlbHBlciB0byBmaWxsIHRoZSBmaXJtd2FyZSBWU0kgcG9v
bC4NCj5JIHRoZW4gcmVsZWFzZWQgdGhyZWUgVlNJIHNsb3RzLiBEdXJpbmcgbWFjdmxhbiBzZXR1
cCwgdGhlIGZpcm13YXJlDQo+cmV0dXJuZWQgRU5PU1BDIGZvciBhIGxhdGVyIGNoYW5uZWwuIFdp
dGggdGhlIG9yaWdpbmFsIGRyaXZlciwgS0FTQU4NCj5yZXBvcnRlZCBhIHVzZS1hZnRlci1mcmVl
IHJlYWQgaW4gaTQwZV9jb25maWd1cmVfdHhfcmluZygpIHdoZW4gSQ0KPm9wZW5lZCB0aGUgcG9y
dCBhZ2Fpbi4gV2l0aCB0aGUgZml4LCB0aGUgZmlybXdhcmUgcmV0dXJuZWQgdGhlIHNhbWUNCj5l
cnJvci4gS0FTQU4gcmVwb3J0ZWQgbm8gdXNlLWFmdGVyLWZyZWUuIEkgY2F1c2VkIHRoZSByZXNv
dXJjZQ0KPnNob3J0YWdlIGZvciB0aGlzIHRlc3QuIEkgaGF2ZSBub3Qgc2VlbiBpdCBkdXJpbmcg
bm9ybWFsIG9wZXJhdGlvbi4gSQ0KPmF0dGFjaGVkIGxvZ3MgZnJvbSBib3RoIHJ1bnMuDQo+DQo+
DQo+SmFtZXMNCg0KQ2xlYXIsIHRoYW5rcyBmb3IgZWxhYm9yYXRpbmcgb24gdGhhdCENCg==
