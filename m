Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8362606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 16:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VCkc3wSJ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mp+0BzYu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9989780966;
	Wed, 23 Dec 2026 16:11:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j5UC70jz3vhf; Wed, 23 Dec 2026 16:11:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 848ED80FA4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798042301;
	b=sUg/EOIOvhEx7G/YjInFm+GjakpbL4igBF4hm7LF+zH0h0sZRCPN/XbTKUZruSuuQa7A
	 xn7Cs7B9iOyKte+SzYMuCQy6P1U9KBGBtozA5RRzEHjM5k1ZHAIiCWsWgi8vUU8m3awpD
	 8A+lhmkSL6jWSob9MExpZ1wP8lVTu0PbulWMubYx/YCrsHm8XA2SjC6q85B4uGJdxgrO2
	 VhEjmOqTC4gW4/Rau+RRBGnTjH859TMmPl3qRR7dnajH+ec9MxsL5ypW/nlsnZeyS5y14
	 hh4rDuaW1fVbDiSAuzjaF5PLpWCO/M20335gVbYbXPONgDGJ/Nq96HWjuEbaRakRdBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798042301;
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
	bh=y6AGQY+ahoxHtlyq8f1P7Gfv56Yc2XRkSxJ4l0qFL3s=;
	b=ZVqU6wrIl8udF772mdq7pnftu1kH8e9SMAm9L1SOQc+X0KDFC49hmsC2vTuQaKuUg+ny
	 8Q5Ik8iZFUN23kL2FSvBq8N1svDmDg6e6PlgeIv8Mtm3ujwIakmPyZTw2hll5q4vY+9sN
	 S2BVlOsUW8RHW0AUSR47ssTL88V+5j1P/FBMMVWy5OpRBRnJOssnSjNWQb9mlhSOBp3S6
	 U+4nBEM69NPQs+Yow/RBFN2lCjbj5TdOepGaWgv9xOZitkqvIyiqiDLWTKOAuEfjsPfBJ
	 pAJjoJ/9rH+OPW913LxmIVgClEq3SMcVsAdpOMaNDkCRf3IDy5aNJ3l1+YB/K60MDrA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798042301;
	bh=y6AGQY+ahoxHtlyq8f1P7Gfv56Yc2XRkSxJ4l0qFL3s=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VCkc3wSJJrqx6yB4tATSw3BNnhWUMc5+ajtn+h2OPnwGa//9jfuyN+CVZHtvx+ZDU
	 fNjfXgc75SVjjnqtueahH+x8XqVDnbdDh/5jo1n/GkqKTiZ9Q9YWeDKPMZueMycQd1
	 E7L0WinWRW0oIPYc6JIGITJixzCtDfhfRHMjbfejPqLUnsFcjufyX5aStkK1T2av+t
	 9SSR9sh982yrdfoOnFkHlE2+Te1EZ5EazFZtqbR+oaG/JoxvP/bFObnBLV6+0KQthY
	 N3cC9LbYA09PRbVBpzwYwO7HpY4c8H65yFig+fnUVynDJYYwl4Uo2YGLOidb2/gF+5
	 3YrzLaXEtz8Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 848ED80FA4;
	Wed, 23 Dec 2026 16:11:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BC5D62A8
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 16:11:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AE01440B33
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 16:11:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wM2F1btDqzgi for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 16:11:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 08A9F40B34
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.9
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.9;
 helo=mgamail.intel.com; envelope-from=arkadiusz.kubalewski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=mp+0BzYu
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 08A9F40B34
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 16:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798042298; x=1829578298;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=y6AGQY+ahoxHtlyq8f1P7Gfv56Yc2XRkSxJ4l0qFL3s=;
 b=mp+0BzYuR2aw6acATmP3DyMBIRb3DtdbRktiL60AjoWa0Pc7rqTHQlD2
 jQTJzkDn2B1Gvof+YggahlPsQmST/SxwKSvtibi5eLHE+qHbcy3skKElJ
 h+bnXQ+WGNoaJvZkHgIjrXOiMws8vrjIPLz0rFr4vGJ2JXXQlB4FzyZGt
 dLuQcg4Dk+hd65z4IC+ySrUgwk7QDAFjITVGenkg6UO9x9uB2NBfL4RA3
 fy0bFOZ698R5hI9bivFuYFWXxGKFIiCXVdI8cQt2PfGr7pGw83DK0Pwkj
 SbYPMDpkaoUks+rC4+582rQs1JprcGLeXRNq/XCfLNYzbrra2UGry4iLu A==;
X-CSE-ConnectionGUID: DzeSatSdTwKCnWHDXWqloA==
X-CSE-MsgGUID: 65/gpoctQ9yXgDZ4xlueeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7024545"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7024545"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 08:11:37 -0800
X-CSE-ConnectionGUID: +GVNZS+EREuzh+SaKsaQzg==
X-CSE-MsgGUID: mSl6krU9SW+ZXSebiQWcHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21261247"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 08:11:36 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 08:11:35 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 08:11:35 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.58)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 08:11:35 -0800
Received: from MW4PR11MB6984.namprd11.prod.outlook.com (2603:10b6:303:22e::22)
 by DS0PR11MB7578.namprd11.prod.outlook.com (2603:10b6:8:141::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 16:11:29 +0000
Received: from MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2]) by MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 16:11:29 +0000
From: "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>
To: James Widner <jameswidner2@gmail.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>
CC: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>, "Keller, Jacob E"
 <jacob.e.keller@intel.com>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>, "Lobakin, Aleksander"
 <aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Jesse
 Brandeburg" <jbrandeb@kernel.org>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>
Subject: RE: [PATCH iwl-net v3 1/2] i40e: leave DCB state unchanged when port
 Tx suspend fails
Thread-Topic: [PATCH iwl-net v3 1/2] i40e: leave DCB state unchanged when port
 Tx suspend fails
Thread-Index: AQHdkmECJQZt4reWfk6i9wvKsPipErdqytUg
Date: Wed, 23 Dec 2026 16:11:29 +0000
Message-ID: <MW4PR11MB698458F9B6DC0C06023944439B27A@MW4PR11MB6984.namprd11.prod.outlook.com>
References: <20261222220820.1792330-1-jameswidner2@gmail.com>
 <20261222220820.1792330-2-jameswidner2@gmail.com>
In-Reply-To: <20261222220820.1792330-2-jameswidner2@gmail.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6984:EE_|DS0PR11MB7578:EE_
x-ms-office365-filtering-correlation-id: ec1c1610-758a-4471-4656-08df610f6782
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|38070700021|261102123227099003|261021121427099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|4143699003|4133799003;
x-microsoft-antispam-message-info: 6Wi+BPqAaNGCLjp6C8V6jnuKpEfyc4oDYEPS5fzRD7WqB64un6msANK52Vj2JPx/wkMN6Tc0KHpfxs8ywxtlhzbR3RSuJOas6QoNvpOWxnzaDWQ4ZHKc+eFKHZOkYn/p0uj7c7BT+uKGmaioAwh2s/2Le0quV75P0m+fQ9u1JfkzXdQtMTSSgs9O1EY5IoeW8w7aWbIelCdwDXWHS3f7u4dSRqRbMVzBgMf4BdwPj6e+QtTlQW91JCsZn7WAkk+hH2zKrv1aYVDSC2/hpFaU4ij8YqNQ68W0P3hYiPeJIWteP3J/MYCPobTGFiNV4MjUBMPPSAraquM0Vpvb/fwBvwzvNrnMx6VER5dLIbtAflpiPgE3jorLQq5oXVELGzN9a6MD6U4+yZzFYS2c9j0wMoFZ6e+Ex2HCOG2g+RdXVoCB8f/ItogB8Sux2VtPR6j1C2rGaoYAv724fxY3COAbkD9iI15Z2GQtONJHPNjpFb4nP2DmaVAbY8WlNYuxqKvvuid8RujZr0/Ucro73p7fx4ixu7ElAZYt1zlfodzIdeQKYXahvDwWVeN8fdFPdrdO+jwpCRNINMCz0v17HjFAqh6lb6qaplQeOMmQ0JZMSvJR4LCDYeK2djnj2CEC3Ad4XvNQhOmrBt9ELVSplMdLxhaCpHyoW7g4zD6APjeFSi0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6984.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(261102123227099003)(261021121427099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003)(4133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?P8jlekbXH5YXAQA8+FG0SI0Nci2pqJQXatBJY2pogtOisk2UFKRbQm2yIAiB?=
 =?us-ascii?Q?EmfIKBzOdTIA/5shvq8kqZXJ+eC4cnNXcfUgTbDFMqEFvtu+MfA9+8bltPln?=
 =?us-ascii?Q?QDLWOK+giQdvEuX3xL6Njc6NbTHM8dGBtA+oqLOh0pSSw/aNAhgfr3xfFIWo?=
 =?us-ascii?Q?kzYkZoQOlGcxtg4mybKViqRnAtleASQBDK73kHZ3u4o855qpyCXvf9ez5Vyi?=
 =?us-ascii?Q?oSvbrHkCNl+fmJyNSTW9aMHMCQ4ouqZsDFzmsPAAiGI7oqW0hj+mtmYisIhL?=
 =?us-ascii?Q?quKG1t4UpWUpHM2fJZUHQFTDApCnQa2Mcb0hwzPkAVGBmZYSW8s3zaRowpNq?=
 =?us-ascii?Q?3tyLnmCx+0wN+ORGtS4Qdljnd/lGIHjs7gtVY2fWiwQ5IQH69o6716wkMum6?=
 =?us-ascii?Q?HBvE+k67xd2yaK3J9UFIZMH+F4MUOULH3LC6Fe9Q8w6h8NhE9e3eIyMqMxGl?=
 =?us-ascii?Q?HVLvTmWaBwc2GIDgn4leWNL+sUMU603b7FI+YF6DNpR8G0amCs5EtqkwjT+d?=
 =?us-ascii?Q?4QMY3lcPEj3rTsO2BKqB1XlsDByq+AvIpI6fxioC6HtR6dP/qaKNMDiovX8B?=
 =?us-ascii?Q?2ZA3DCcytH1JJn6mB8f+LvVog6EgNOIAd8EhL6DqiAdcg/+4gN2VwmPweZtn?=
 =?us-ascii?Q?CnPlgL2s4HWGkdp2SoIvD/bNO1Vrh3yUNOzNmQg5VbrqSt2SihxrIsafEl1S?=
 =?us-ascii?Q?ZY60i5NhyHsrjJXBaPO+k8yKvBYS9AKFFbjpOEQoYGlm9+Q0bbrO5r6b1DIM?=
 =?us-ascii?Q?eDEKpBi2KpJHuLGFH+NQEW/hMW0USYtaDuZ2HO/9b5zrh1odMNldJ5G5ukGl?=
 =?us-ascii?Q?LHpRouPfFAk7akCalKoVSjFeK4rX7J7ZcANpArn5ykeHUNh5VlmRsFI8Tcsw?=
 =?us-ascii?Q?c6ExaDxmR7f1lcroctmKdHzBKxRFhHXjDzeqwsJN/JumxR7OYEEV+QfpfSGL?=
 =?us-ascii?Q?vdbgo2Dv7R7YOKa+Ta8jSHP1yZeP/Dw1JJxdxlGxehW6jCjfkspnx9Nz4EpL?=
 =?us-ascii?Q?HXMrLq6Zq2T2j+cJ++ntABj6XlZil+Ylsswmq+saE3wBR+u4mRXoDCdHgIOp?=
 =?us-ascii?Q?q3qFrYFm/C3/V+kirAdtD/NL5AgYNLiw7CaOkKgaM3bEGluAfXGAbTKpYqqU?=
 =?us-ascii?Q?4ZDEMSUi0Ka5iC7X16PTQfr6aziBgyi5OH1/OoEtXGj3CyfopVmPyj2tR37I?=
 =?us-ascii?Q?umk5dC8PSMhgEE3kNgsp23n8Ovs2PnkJprKxs01dC1OfOFm30uxnJ+pu4rLh?=
 =?us-ascii?Q?QZ/8pcROmhoTPKXaRZN/duU99g9ffS1dg/SMBVCEG44cIaHImEWiPDR933Fb?=
 =?us-ascii?Q?0RV4QRhWGKqQBFvoSHuHSs4Aswl4rQ8pLBjGHk3YNPh1yAbosNurYKLthHMk?=
 =?us-ascii?Q?9jepbllN0hxlyMDyLscTX3efS1k024sk0vt9uwXv63gSijCcTvu4AsQOuZ+3?=
 =?us-ascii?Q?BSN4cfGZycnAD7W/ScqrP77QMukp+6i+jI3rN5onxCAfkuk3kgg0gziNnq/T?=
 =?us-ascii?Q?tu8O/UzLzj8pLwHhDvm5y4HeMVZzNSUY7KD5Wg1z/nGsPvSHtIi6j9oRyZ2h?=
 =?us-ascii?Q?X2SBlL7cngsHjpQFfZCmp8ZUw6w/VUKavH4JzZGSItMMJa3cz1qRqA2tFQ27?=
 =?us-ascii?Q?kGUainCItpbXFlTW/LNIexAd/8qlzjfQm+D3cfUcgzuf3H5y9/x85FebjzCd?=
 =?us-ascii?Q?kYLzbueYwYKyYvh5xMhQLrichbHtP0Y7IrsToz7OMUKhXoqEmW5+n1al4zys?=
 =?us-ascii?Q?Wv3KNwgvNw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: NPtqLrWYwGI52I0VItvGsWbOWCVz1UxHv5Q/E+O2LXHkp46f0m0jfr6cF0uQvXJsNNXdU33POufWrOqN/6/Fs0tJvxXbJQKCrrt7WOSU9yzPvfV2W5+KUJZ787IGQK2qA+UbNc1hWSbVY3YlmLFPPOZ99Y13w1pclpClGuXcTemOIDAXEmzxfYVXzdNRLPqlvseZG3jUqfzMCk0Skd0PPUnGu3Zi5aBmRJmQ7QOyO0QNmJWt7zfS7ETMgn1DEDD0EBmHBBd1eYTv7F/EN8hdiCimIFZmjDHV9+tu+yjGdBTaTp3sYsa42wbpY65r/MZaT2f81n3rmLA22CSyILvKjg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6984.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec1c1610-758a-4471-4656-08df610f6782
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 16:11:29.8737 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4VFPtOvzGpe4X1of9RGgRXOVqXGpJIMil+c8WYBJtHSRKBsK8eXRfPHAik7TKfhnFQ5R+tTetiZIIdHuJ+q4oa6KMBTS0dewHzLxqd6yQaM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7578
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>From: James Widner <jameswidner2@gmail.com>
>Sent: Tuesday, December 22, 2026 11:08 PM
>
>During a DCB change, the firmware can reject the Suspend Port Tx
>command. Before this command, i40e_hw_dcb_config() changes
>I40E_FLAG_DCB_ENA and sets __I40E_PORT_SUSPENDED. If the command
>fails, the driver requests a PF reset but leaves both changes in
>place.
>
>A dcbnl request can reach this path when firmware LLDP is disabled.
>Nothing in the PF reset or the rebuild clears __I40E_PORT_SUSPENDED.
>As a result, i40e_vsi_stop_rings() skips the wait for disabled queues
>until a later DCB change clears the bit.
>
>Clear the bit when the command fails. Change I40E_FLAG_DCB_ENA only
>after the port is suspended, so that a failed suspend has nothing to
>undo. The code between the old place and the new one, which stops the
>VSIs and sends the suspend command, does not read the flag. The
>transmit path can read it until the VSIs are stopped. It now sees the
>old value there, which matches the configuration still in use.
>
>I found this by reading the code with the help of AI tools. It was not
>seen in normal use.
>
>I tested the failure with KUnit in a QEMU guest. A stub made the
>firmware reject the suspend command. Without this patch, the bit
>stayed set and the flag had the new value. With this patch, the bit
>is clear and the flag has its old value.
>
>I tested the normal path on an X710-T4L (NVM 9.53, firmware 9.153)
>passed through to a KVM guest, with the link at 1 Gbps and firmware
>LLDP disabled. I booted each kernel, without and with this patch,
>twice. In each boot I changed ETS with dcbnl from one traffic class
>to two and back, three times. Every request succeeded, and the
>reported ETS settings and transmit queue classes were the same in
>both kernels. The queue classes did not return to one class in either
>kernel. The firmware did not reject the suspend command in these
>runs.
>
>Codex Daybreak, DeepSeek 4.1 Heretic, Claude Mythos 5.2, and Claude
>Opus 5.5 helped with research and tests. I reviewed this patch and
>take responsibility for it.

Shouldn't we use Assisted-by: tags instead of prose? see e.g.
96f01b53c2d0 ("net: xfrm: reject unrepresentable espintcp transport headers=
").

>
>Suggested-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
>Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based
>DCB")
>Signed-off-by: James Widner <jameswidner2@gmail.com>
>---
>Changes in v3:
>- Do not change I40E_FLAG_DCB_ENA before the suspend, as Arkadiusz
>  Kubalewski suggested in his review of v2. Nothing has to be
>  restored now. The helper keeps its old signature and the caller
>  clears __I40E_PORT_SUSPENDED.
>- The bit is now cleared after the reset request. This is safe: all
>  VSIs are already down, so the reset does not stop their rings again,
>  and the rebuild takes RTNL, which the dcbnl caller holds, before it
>  restarts them. The race noted under v2 was about
>  I40E_FLAG_DCB_ENA, which this path no longer writes.
>- Dropped the Suggested-by for Jedrzej Jagielski, because the change
>  to i40e_suspend_port_tx() that he suggested is no longer needed.
>- New subject. v1 and v2 were "i40e: restore DCB state when port Tx
>  suspend fails".
>- Tested the normal path on hardware.
>- v2 went out through a mail client that replaced the tabs and
>  wrapped long lines, so it did not apply. This one is sent with git
>  send-email.
>- A failure of Modify Port ETS or DCB Updated after a successful
>  suspend, which Arkadiusz also asked about, is fixed in patch 2.
>
>Changes in v2:
>- Move the failure handling into i40e_suspend_port_tx(), as Jedrzej
>  Jagielski suggested. The caller only saves and passes the old flag.
>- Restore the state before the reset request to avoid a rebuild race.
>
>v2:
>https://lore.kernel.org/all/CANY+HFeOn9f3ihaC2PZJX8ycvBWOSU17ENH77=3DfM2Dq=
Nv
>p+0pA@mail.gmail.com/
>v1: https://lore.kernel.org/all/20261221030835.2626358-2-
>jameswidner2@gmail.com/
>
> drivers/net/ethernet/intel/i40e/i40e_main.c | 17 ++++++++++-------
> 1 file changed, 10 insertions(+), 7 deletions(-)
>
>diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c
>b/drivers/net/ethernet/intel/i40e/i40e_main.c
>index abbc71e81..937d95360 100644
>--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
>+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
>@@ -7013,18 +7013,21 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct
>i40e_dcbx_config *new_cfg)
> 	 * and suspend port tx
> 	 */
> 	if (need_reconfig) {
>-		/* Enable DCB tagging only when more than one TC */
>-		if (new_numtc > 1)
>-			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
>-		else
>-			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
>-
> 		set_bit(__I40E_PORT_SUSPENDED, pf->state);
> 		/* Reconfiguration needed quiesce all VSIs */
> 		i40e_pf_quiesce_all_vsi(pf);
> 		ret =3D i40e_suspend_port_tx(pf);
>-		if (ret)
>+		if (ret) {
>+			/* The scheduled PF reset recovers the port */
>+			clear_bit(__I40E_PORT_SUSPENDED, pf->state);

Nit: the line below the comment is there because the reset does *not*
clear this bit, so the comment reads a bit backwards. Maybe say that
rebuild does not clear it, or drop the comment.

With that:
Reviewed-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>

Thanks,
Arkadiusz

> 			goto err;
>+		}
>+
>+		/* Enable DCB tagging only when more than one TC */
>+		if (new_numtc > 1)
>+			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
>+		else
>+			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
> 	}
>
> 	/* Configure Port ETS Tx Scheduler */
>--
>2.43.0

