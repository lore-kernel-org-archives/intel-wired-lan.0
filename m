Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425A1606A322
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 13:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=t/JnqwTl;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gRtRJgr4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1ECDD862C7;
	Thu,  3 Dec 2026 13:47:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZmNaj-XQcbOr; Thu,  3 Dec 2026 13:47:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6764E864B9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796305622;
	b=XdygIXWeG3lMcZLlQZ4mS6KtaOv5SH+xpa5MvKJIdXcDvnVl83zbGliALkXb2Tg2Z7t/
	 KcZFaM7UdgeLNm7LMO56bqlQw5CE9D2ed29tGrezQGbnM4sGZiJ9F9ERS9ArwrlfM4TBE
	 Unbq2/rgEDIYFHNCKf62NwY4wiPTU+RlTlWhFaNr7Nz/ALLmQndQdIGJ6fhGkCyWAU8rv
	 2P+o4nOphnYrwjgu3eKrkY4WQO0YBlVi4+C5uX5pkDF3ByFlle8xhD7nJHnr5gECTAMWp
	 ROqz47aTGsUGOp+Up+EUsMnYsX9cAfuzlcsTXlkT7MBeNCaRF9doHBK6DT492ueRIFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796305622;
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
	bh=XSwNgaJwYdoEroXCuP8hkdJe3LVhqlgEjf4yCHL6pB8=;
	b=a31XApioqbR5WIOVL1mvWxtcEB0zalp0KH12UqIsnX9Bz0QXcCSEyy5yAnO5QnvrwMTQ
	 4FjJB48Q5GyGvNLVZU0hGNQFLoDHPflJHrgENEq9dxoN5gy1+nXIb1R/dCMkY4QJ/usXX
	 DahasHySUejBFYZ8q3AwKHRyT1FiVF8gkJJNFgmYUb2YjXkIjzm/98nImWAETlIhyIGCn
	 PORpk6zSngN9cFEMWXpKvZQt3V+eJ6gcxgT7FEN7sVX3wcmcf480As/05dt/I3UDZzqWP
	 LKd2N4x8KswUIARn1XgSq/vCnCK0i3I98std8lX/sC4KH5JJnz8tkXvHCgtbiEA/VaQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796305622;
	bh=XSwNgaJwYdoEroXCuP8hkdJe3LVhqlgEjf4yCHL6pB8=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=t/JnqwTlsRvhrgkmW6hfI0a4IfpQaGK8cixrwZa3USofg2OvPVFyuVO0M/Bxn7/O3
	 cFf3tP4VOEbxuYqtlVocJGG5KOHo5R3iH8qnAamv9/8Zu8saAiIE/v+UlA4j7g1zRG
	 hCHrygV9v+4/fSJ/SmMwsMO3SukaBaUfjxillju0kP/t3dn5zr+iPUawOYEBZmd03n
	 Arcpo9DKLTi/KDed6cIe3JHtiEU2HBo0X9BHmwM7lGDsPkCcDWHpIYrrzkwULdolQe
	 /LhMhsrqm+OLQGrD5P/bZq0hhtJiFOjMSpu+b36qXER+dTtFpExnYlEjnWsfxu3ygJ
	 EOfvKmwFf6PGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6764E864B9;
	Thu,  3 Dec 2026 13:47:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C413A3DB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 13:47:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A955C40A51
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 13:47:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6QFAysrvAjKW for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 13:47:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D163540A38
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.14;
 helo=mgamail.intel.com; envelope-from=rafal.romanowski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=gRtRJgr4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D163540A38
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 13:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796305620; x=1827841620;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=XSwNgaJwYdoEroXCuP8hkdJe3LVhqlgEjf4yCHL6pB8=;
 b=gRtRJgr4D2zBrHeUCszfcXjEgLj1LCHTSrUmeChFIhcCX7MDbJ3/aVKA
 /xxyTJPX+1X+7cQEyVH9+xc5PXHfwONiVQzRTJml95vwZOyuM4LSYnb/L
 M0RTF29qPLQOjLKBVTCBnxkpyQEnX9X7uXFLLt1Q05sCX4dxYv/wM+7k7
 gNB0f2R84VFi0CkQAI5rKHn6ww4ECJ4Pusgg2qCWg5crT4yULZ7aNXUd4
 gA0rhKhgEatBaN33CUvYVTMsqfIeL9jJhewyOXz41ywS5VA2ZZwIzS/Z5
 giIoFyuaRJoXhJ+0v5lg7tOvV+Zd8cvA79hqWG/dqDKSludmmfOvxl/F0 w==;
X-CSE-ConnectionGUID: 2MPbkMBOSRyQKS4A5lj1YQ==
X-CSE-MsgGUID: nvexyowAQ7q2E5G5VvVD4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5238378"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5238378"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:46:44 -0800
X-CSE-ConnectionGUID: aVM4n3xeTz24HJdqbzuUkQ==
X-CSE-MsgGUID: rucOWVZyQYOfISjVm2yAig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13746163"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:46:43 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:46:42 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 05:46:42 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.46) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:46:42 -0800
Received: from IA3PR11MB8985.namprd11.prod.outlook.com (2603:10b6:208:575::17)
 by MW5PR11MB5786.namprd11.prod.outlook.com (2603:10b6:303:191::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 13:46:38 +0000
Received: from IA3PR11MB8985.namprd11.prod.outlook.com
 ([fe80::355c:96ca:a45:dd5d]) by IA3PR11MB8985.namprd11.prod.outlook.com
 ([fe80::355c:96ca:a45:dd5d%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 13:46:38 +0000
From: "Romanowski, Rafal" <rafal.romanowski@intel.com>
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, "Karlsson, Magnus"
 <magnus.karlsson@intel.com>, "Karlsson, Magnus" <magnus.karlsson@intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>
CC: Eric Dumazet <edumazet@kernel.org>
Subject: RE: [PATCH iwl-net 2/2] iavf: fix USO for 32-bit systems
Thread-Topic: [PATCH iwl-net 2/2] iavf: fix USO for 32-bit systems
Thread-Index: AQHdZ4zewQ76Pg9g9kauOoaqJd5mEbccMBaAgC9aLhA=
Date: Thu, 3 Dec 2026 13:46:38 +0000
Message-ID: <IA3PR11MB8985AEF0A6FED13B809CBF488F4B2@IA3PR11MB8985.namprd11.prod.outlook.com>
References: <20261029100159.920118-1-magnus.karlsson@intel.com>
 <20261029100159.920118-3-magnus.karlsson@intel.com>
 <CH3PR11MB566895A0878674313F8F87DC01E5692@CH3PR11MB566895.namprd11.prod.outlook.com>
In-Reply-To: <CH3PR11MB566895A0878674313F8F87DC01E5692@CH3PR11MB566895.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB8985:EE_|MW5PR11MB5786:EE_
x-ms-office365-filtering-correlation-id: 85965f4f-351a-49d8-666f-08df5143dab4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|4143699003|11063799006|261009223027099003|921020|22082099003|18002099003|261022115727099003|56012099006|10067099003|261021121427099003|261021123027099003|261102123227099003|261022075727099003|38070700021;
x-microsoft-antispam-message-info: BEYtSBEKsEGytUL5EbpsVeuaYqKK8e0OSED/uG1zSv1AFHfTCOkrDB13q2T2+Nkt7IMDhEzD/jY0ccbRQJ5zgupUItuqFNH7XQyFpv9ycK+3Eeu2zGSvVpPvbhT/y0i8gMbTEHsAb2ehy37tIl9Rc+jiMovV9u3aDgB14UEGw2vhIyqz8FodnPFA7DttOcjiBqCb99l+/ObdLlBk4YOUsK9fHpX5/sIhla9cqITTzv1eaTFTjlrKJckm/ucHjTNv1VqX0Cs4v9kvZgbVirj0/uaBw8BF5UqqEulzjpmtIoN6u5wj+cZBgv686+feUHVSbZbnRx660njiAZzi4/B93HrAYx5Fh3zV3nnQ+vFIJTUJzvJb4Gl9Vsv+3yBg8fJNeCB+vCZSVhn2IjazjwH9RExT5TWcH7qfXxYc2toFM1tgbDRPWhO6KZpsSluXZ7HbyCklbM+Ws6jbmnoFu5TLMAjiTtuUaIxd8vgj5aH5MueTyeqc4s7gXeDqBRLspsI1dd+HZAPiQjO3Vb22D9syUJ7gYksYIrasYRLkW6myYBfq/lVUiFAtMr7cpnrPu3QXTdGVWIwSPnbGvXTxzy4S1Ec8ib6u0c38GpfrZbjqgaU5tlUT2GxGee5uhZbo1kKehmS7rBxFFq245D0UOkOEZiS40e+wrP2Eu6qJIxk3vb0V396664RvxtpwdjzMaziTeZfLl93Fa0BBvd1Mn0P9r0yAAnZO59JHbgI+keWQ1hYQZEA2aGQQRaULB+3nrJb8
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB8985.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(261022115727099003)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022075727099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?+oq3MsJ3N+wT7yxokLBHtHD1YlwCDKFxmhro/iQdAOJ5cLLGziFyBCy1/qPG?=
 =?us-ascii?Q?mMCZLa+oNApPsXhaknKG8LLL6KJVup0Gjk8E6s+JQjqbKDvAEwa/c6HOM+Ul?=
 =?us-ascii?Q?Y1uWMn9fy0eoo0rZPuzTxVAYRu4ydd2nlArI1US5GnTOkaPHXhCaWMeMyJvq?=
 =?us-ascii?Q?E7pK7BUh4lbOobBkKQ/Mghr7kO5B0D2APyJhStbDa1UwGVKlcJqUXi/lYu3B?=
 =?us-ascii?Q?i7D4ojd2TdeWtRdUaUDgxpwYqO5rD0+FXFMPT5EBH6gxjbI6rwgi2Gl/9Rw4?=
 =?us-ascii?Q?RvDTSl5mN8kbhKS6o9MQgk+O+RwXc1hYF3l9VGpLDDOQtjncKYuCr/gRasbI?=
 =?us-ascii?Q?/NpxXbjKU0jPn30Xnv1ArDGCAZ0LPsWR6YYBQFMQHFGa/FRoDGleDeDJT7Y5?=
 =?us-ascii?Q?n0/DCZwtzo6zK5D22mo8soT6Sx4mMs/XfOYYqDgVrhPR5ILOpXBfk+cqdag6?=
 =?us-ascii?Q?vgF+7JtMmILoqeNdpbmkPpCDzRwZw1fIr3mTLsVsIyrygT084ydmkSAgXub9?=
 =?us-ascii?Q?wWVNzYAIOuFt+b/h5/TgqYwtckrPO1c/kELaRcBVnzhu5Lp7KfyMM/FmsXeT?=
 =?us-ascii?Q?ur1qfIJkwuWp9IHQVNkzCIWPqagi6vTnzYo7hfo/RnqKcUPcuCAI4KqBA2Oc?=
 =?us-ascii?Q?AugG7QbcfCoIdKfyWgX1OraHlJKSvWi5a2fAoOqdflW2Vd7vVb0Vza5/LN1Q?=
 =?us-ascii?Q?WvzgYUL965z3e4F34WyMJTowxqFHGFze63gCy+/id8k4P7L8MuguU9EgmJyN?=
 =?us-ascii?Q?wb8mDSaR61cEGP2Ncwf9XLaxcMUmL+TEdIzUgCWkjZc5G8ai6P6OLw5sCMjY?=
 =?us-ascii?Q?1RZpTJYb+bubSfWd8+sJwJzmK7A4v+2srdt8cbjv6HfbO7htaQVyvFUGJ90C?=
 =?us-ascii?Q?eA4aPzTBy9iC+Pyi1/NmwgRkTeF8eMJlN+V2LTBeuWmNcO3+HepzmPYwA6dM?=
 =?us-ascii?Q?BIaaGNLhTYpSbILOZnfYnYBpMcR/o7CexHAJIbSx9DC0isbFU94BLruG2lNn?=
 =?us-ascii?Q?qD7/GvNFd7TdY788EnjlmJe/v6KtZ/mkiJbkBxw1xzr+9KVFyFp4PEbHLFPS?=
 =?us-ascii?Q?LBLFihAsqMNU8ELVVLDakL5pNgYMyly7/142kGwBdzDyJYjo7E2ZEzHd525t?=
 =?us-ascii?Q?TJWcyl7vee/N9Vi+wY/gA0ZLb4t9+3lnIzKXxfEg94J/kGjrYEFGNoi5jKqo?=
 =?us-ascii?Q?ndLAXnikmLIC69DlEJdZrj7pe5YEQs8hghIm8EQdgIg+ysYgMXWtesCoCFAE?=
 =?us-ascii?Q?jp26fQ0pmmHiddRnEE9W56bxtgIQ0R+p7L60j+1PkGb5UMQ72Q7otFY3hayL?=
 =?us-ascii?Q?q+jujbGptXuMt1ScIbD1U89cTU/HuQjgsYuYtd/A4ZrJ5HokRQIZflB7A6eI?=
 =?us-ascii?Q?/S7ZTQhesSsepwxMSnVrOg9brMOSvCT8AxkUL8v0t3y5m8fgGJOa3iHPe03e?=
 =?us-ascii?Q?u0ezER7oEMZJEBj6jVBHVASVG9qBMM8grcy+FMYyOZA/KbyMevXeuXy0x++M?=
 =?us-ascii?Q?Urn/qAewU6WwTjm1BTvXQD6u6NHIzJJlNax24ZpLqvx6mpWWIK9z62w+CQEq?=
 =?us-ascii?Q?r/CnxLfRezA15Kx+v1h+9ZKTDPbCTkjWJslpXqmcjgWOK5dPokXBtYpHwqr9?=
 =?us-ascii?Q?m2+c/MXeRGGZKrRUWZvbAR8tfpA2cYuaWmUxZNkNzjJB2FQb0Z0n91fqPumt?=
 =?us-ascii?Q?YFtL+ptK4fMrq+IVhqS94iAPdqb37KW6h5PiQ9pjYK/AReo/soB543ASUqsz?=
 =?us-ascii?Q?YwHBjB/gyw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: WDUpRrIZAIJlkiytswp+MdwXY0OzZN88Vl2D0HIB5JQcCUOcM2rbk0zeQO0cJRH97PrICFmVGlnLmqJOCigQEkeiD7AhdlqnGs5JVvCwl6kYpd1DmMrHPCCWMguq3lbPkmI2ZrCuajWnXjvoLH2QNm7AgH0GIAX2FcX3hV3tCc9I3+LohnWfQespuQPKGq6PfMoM5UAAJzRK0iWEAxlSEDGUaU4kfOFISmBLSuejxj/P1YvpZw9pVyF9TD66GK//Xbs5tZseSWi2gbvlCWNq7AytV9Vekp7oqu1h/PuIsFU+5d+Pil41iUeM/1U6Iq+c/vtb5HK+pfaox0mj7D3WBA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB8985.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85965f4f-351a-49d8-666f-08df5143dab4
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 13:46:38.3386 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1RcM+MwWXAVT3XLV3DLTlg5nW3GsGAO2izKztHj5LqQwbDemVRMqH7KdmwH2T67XFEBColmiwymwT1XEKq32xCluHuF+aRVsvpwiGLCAldg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5786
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> -----Original Message-----
> From: Loktionov, Aleksandr <aleksandr.loktionov@intel.com>
> Sent: Tuesday, November 3, 2026 11:39 AM
> To: Karlsson, Magnus <magnus.karlsson@intel.com>; Karlsson, Magnus
> <magnus.karlsson@intel.com>; intel-wired-lan@lists.osuosl.org; Nguyen,
> Anthony L <anthony.l.nguyen@intel.com>; Fijalkowski, Maciej
> <maciej.fijalkowski@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>
> Cc: Eric Dumazet <edumazet@kernel.org>
> Subject: RE: [PATCH iwl-net 2/2] iavf: fix USO for 32-bit systems
>=20
>=20
>=20
> > -----Original Message-----
> > From: Magnus Karlsson <magnus.karlsson@intel.com>
> > Sent: Thursday, October 29, 2026 11:02 AM
> > To: Karlsson, Magnus <magnus.karlsson@intel.com>; intel-wired-
> > lan@lists.osuosl.org; Nguyen, Anthony L <anthony.l.nguyen@intel.com>;
> > Fijalkowski, Maciej <maciej.fijalkowski@intel.com>; Kitszel,
> > Przemyslaw <przemyslaw.kitszel@intel.com>
> > Cc: Eric Dumazet <edumazet@kernel.org>
> > Subject: [PATCH iwl-net 2/2] iavf: fix USO for 32-bit systems
> >
> > That USO works for 64-bit systems is just pure luck. Currently, the
> > computation of the UDP segmentation header is performed using sizeof()
> > a pointer instead of the sizeof() the UDP header that the pointer
> > points to. Since the UDP header happens to be 8 bytes long and a
> > pointer is 8 bytes long on a 64-bit system, this works on all those
> > systems. But no such luck for anyone using a 32-bit system as 8 bytes
> > !=3D 4 bytes. So fix this by using sizeof() the UDP header that the
> > pointer points to instead.
> >
> > This was found by an LLM while implementing something else that used
> > USO.
> >
> > Fixes: c91a4f9feb67 ("iavf: add support for UDP Segmentation Offload")
> > Reviewed-by: Eric Dumazet <edumazet@kernel.org>
> > Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> > Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
> > ---
> >  drivers/net/ethernet/intel/iavf/iavf_txrx.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/net/ethernet/intel/iavf/iavf_txrx.c
> > b/drivers/net/ethernet/intel/iavf/iavf_txrx.c
> > index 8982cf75466f..2c290d7788d2 100644
> > --- a/drivers/net/ethernet/intel/iavf/iavf_txrx.c
> > +++ b/drivers/net/ethernet/intel/iavf/iavf_txrx.c
> > @@ -1807,7 +1807,7 @@ static int iavf_tso(struct iavf_tx_buffer
> > *first,
> > u8 *hdr_len,
> >  		csum_replace_by_diff(&l4.udp->check,
> >  				     (__force __wsum)htonl(paylen));
> >  		/* compute length of UDP segmentation header */
> > -		*hdr_len =3D (u8)sizeof(l4.udp) + l4_offset;
> > +		*hdr_len =3D sizeof(*l4.udp) + l4_offset;
> >  	} else {
> >  		csum_replace_by_diff(&l4.tcp->check,
> >  				     (__force __wsum)htonl(paylen));
> > --
> > 2.38.1
>=20
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>


Tested-by: Rafal Romanowski <rafal.romanowski@intel.com>

