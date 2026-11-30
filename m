Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488DC606A32A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 10:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PO85FxaV;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b8AlxqQA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2AC96405F1;
	Mon, 30 Nov 2026 10:06:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S1zW9g90NRDc; Mon, 30 Nov 2026 10:06:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4AF55405E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796033209;
	b=I0EY/r9Jxo0pgKTYatu9cEwK5XAJENDxqeO42Q4qvBOu4kXNxC9fW0LJeSnDb7ytB0/Z
	 My13zvZxoDJ9ZRoqxPwpa36IxZZkbkMz/Zaqbxi7qamitgTJzF+p1jVkwS8/xFk7ZBCxP
	 uUntcxCQOsSh40jQC4zQAL0lB8y7TuKT4KWdE7SOIcT+Kb511z4TNQw8yQiwCMZxHS2sm
	 SktrLnYAMqG6RJT3WjcZZpfE+Q+MsZ18/B6ImNCclYODCMK9yqRnSekPvswRaSHpALgBR
	 HiYoiorf109LVoU0cAD5zNHaJJNoXd9T+GN3W87NPfjXmtaYZi3Hhzo3/sEtIgjCCHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796033209;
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
	bh=NMzQK4i3K8YpqfgkpZgalx91M6XGhHF6WTwBkP5SigU=;
	b=Z5WROWDv9iiZHZSxJqi39MOgoR2Lu09xX23HIwsZuPyyP+7T64YCcyoXJ+QPXy7UK6cS
	 DbRi+TGjmrKmbZNdHhMmxrhQuh1OvvWTtPYquY5YnWLMWoXRz3JgXkQ8ZXJsKwbJyTDJ4
	 qlvuiIJITpdunCrRUqVaUthJMJLokVLsnl55gOb4hS8HcFJ5GGsHFm3f9t0f9StvMXwDb
	 9Pplg2R0+c1U4uQt5d1EtBFKgJdN4CJOItH/uo8omuVjrNQ5mql2BrXwjzi0Bo4KJK05S
	 mQYyiyd23l7HlXpiibpCHpai5qtETzuqnYZ82+c3PBTBIKbKsUFJDq+0tzpXa8ojWmw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796033209;
	bh=NMzQK4i3K8YpqfgkpZgalx91M6XGhHF6WTwBkP5SigU=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PO85FxaVJzvBdLd+tZNkyswBKdDJCuo9aXRL1vjsbFKCUOtUHwOCnRkSHwyFi0VtN
	 pXLa0I3lYHhn6i//y2HwBM0DGvhUys5QWsz+pCphzQKRtij57ES2S6wJwopv5+OeOQ
	 Cv7NwC5tXs1vZ56yvGFZsYJuiV+0OeUFfdYzZ+6qD/wY6y/qI0mK5LlLy/xv08tpFO
	 pI3yfwc6Hsf3FfgR18Or0BkSqQxvc9gIG9mOXrSau/Z2KIyZmGsRnQx8CNvL+M1crZ
	 1wNFd1JARbe4jTfaqQ2ax0OH3ILl9FAh7qt2F4PK3yYS7+c7TqLQ72Sym+hxw9Hmlz
	 LiVzx/gPCN2Ow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4AF55405E2;
	Mon, 30 Nov 2026 10:06:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0095449D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 10:06:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E686480BC0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 10:06:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 45pUjNkuhNoc for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 10:06:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0C8A880B9D
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=patryk.holda@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=b8AlxqQA
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0C8A880B9D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 10:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796033207; x=1827569207;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=NMzQK4i3K8YpqfgkpZgalx91M6XGhHF6WTwBkP5SigU=;
 b=b8AlxqQAC4WWi8xKdT6JG5KZAPvpKUHV06Ji6Ym/4QNQdnR43VgPNUOR
 OlpO3nSnBV/f92IkQw4JbzkcikApMt3nRzSgljnmjdHufigb55Te+TF+c
 MlpqoiNfmktL7iWXLhxpjElcGS/rsiHeoF/D1lUJApgAX+joeswB49VrX
 1m0k/4AiBlTiq7ZSSizCl50Ok79DHQOECvPJNoEPlX6nZ+visHFrhEm01
 HEkRKfDe3oBOKBB3Gaec3F0rqzeWvszUQ4DPysZ7MKmYlTDsIQEsS6bjC
 0/a/oWZeveo4NOADjgvwRsemD+PAxKqmmwhKwLe21Z8BRMa5DsGMduknh g==;
X-CSE-ConnectionGUID: aUy6MneNQgy7D2Z95dUp+g==
X-CSE-MsgGUID: g+p8qdrJTYiresKY7hzQxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4878065"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4878065"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:06:47 -0800
X-CSE-ConnectionGUID: 734aKtSNRaiuQQfBuLQWjA==
X-CSE-MsgGUID: Ig/jFh2lTXuNJGAyNgNUhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13498580"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:06:47 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:06:46 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 02:06:46 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.13) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:06:45 -0800
Received: from SA3PR11MB066336.namprd11.prod.outlook.com
 (2603:10b6:806:588::18) by PH7PR11MB8009.namprd11.prod.outlook.com
 (2603:10b6:510:248::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 10:06:38 +0000
Received: from SA3PR11MB066336.namprd11.prod.outlook.com
 ([fe80::63d2:b3d7:78ad:1a27]) by SA3PR11MB066336.namprd11.prod.outlook.com
 ([fe80::63d2:b3d7:78ad:1a27%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 10:06:38 +0000
From: "Holda, Patryk" <patryk.holda@intel.com>
To: "Zaremba, Larysa" <larysa.zaremba@intel.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>
CC: "Zaremba, Larysa" <larysa.zaremba@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>, "Lobakin, Aleksander"
 <aleksander.lobakin@intel.com>
Subject: RE: [PATCH iwl-next] ixgbe: allow loading XDP program on hosts with >
 128 CPUs
Thread-Topic: [PATCH iwl-next] ixgbe: allow loading XDP program on hosts with
 > 128 CPUs
Thread-Index: AQHddeIBCfg+6DU4TEirjy0xAjALCbdGeSTg
Date: Mon, 30 Nov 2026 10:06:38 +0000
Message-ID: <SA3PR11MB06633680CABB451C1A1580931F8A4E2@SA3PR11MB066336.namprd11.prod.outlook.com>
References: <20261116151713.3117437-1-larysa.zaremba@intel.com>
In-Reply-To: <20261116151713.3117437-1-larysa.zaremba@intel.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA3PR11MB066336:EE_|PH7PR11MB8009:EE_
x-ms-office365-filtering-correlation-id: 6abc128e-9715-4504-b0d5-08df4ec99fc0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|38070700021|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|11063799006;
x-microsoft-antispam-message-info: VvfRhRPzQM4Z57la2Ro7nV+OcqJmJxb9Vh2Ze0+gN+pHf0qkexsBXPwLwhwChPt2h4RN5P+RwPFE/Nra0vEK5o19QMd8FNuo8MKXbJntL2rJZwT2QMJ5iFsAlZFFj5yzXW48KQUVodWiUDdwLf/n8wJB6zGUe3eD/+WY7nx3gezfWQrW3h/Z+UiCQ3T6vDwq/YokNFmLo/FjmIm99u2OxBrOAR2A//uMEVd8e/T+RZPfu1Hu2iBVnqA5g95IUXQOhd5buu4ZfkBfRovLnUtWvDJDPkPN8gomppqDTU+qF9s10JPo41N+U/3sgmMMBRCr4n6ZFO0DpTVPOid5F0qlX3e8XCwKRk6ADRS5p0VAWRjQ91mkVCNWmIzW1LSK3ZOGjyudmzZoh7jo6E0iaBUWgUUEpUfZtyW6VRpLHvox0zK89r54MNd73QOX6tlEmOEftKrNTcFsznB6QzlVlvZs3RhEmD+IfRttThtDEJhFHJ5d5RoVZPYEMlhWALhLaPAGC3RYJggW5ZhdotM+KfX5EX4FxU63bdi0Ttzsj17PFDa75m6ohPVDZ4D0CuEZsbFHDg2kTmTWvIZ9ffkC06kPCkKa/nVrCvPRxxKn9Dq2ykj0Pprbfihc/Cr9MGh03kZu44IbJHn62IvXHVhzZpRwQymK9uY4M4tMaofeltvIA69c0wmBCUpy/Jkl+TLDh+4fc1bjDzy+kg7yeMd3HSMYBzR3L8Mam2T4Dq2fijdcA1E=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR11MB066336.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?rZ2oL0COT0g/axpzxJkds14FOC8cLtPgczau5GFOCyhOWSOnP9BExv1N3h?=
 =?iso-8859-1?Q?9N/yDU0mSUK+uq81Zu74veZSZg+lmAhVWzs2Gedxln6edGTS+OOcBnYF/l?=
 =?iso-8859-1?Q?DC1wDvkunT31/RY4z0DAz/JeC4hKIvq4pkHy0nHdRM8PddqS96XRXh7gVM?=
 =?iso-8859-1?Q?bQMrxOAlnLalluksu/2bMtxfM8JDUpRJkcP0eOv5MSJaGi8wvtxC+WVhEV?=
 =?iso-8859-1?Q?psZ4WmhPhEVXEIhJ5iXUbXcHiazJj4jFNby9YHeGlGqvVy1W70cok5lKIT?=
 =?iso-8859-1?Q?Fnop1JPzNyoxaQOMqXeqc47EXWdukpFm15nsUXyZkjY6C9Pym8xre36uE2?=
 =?iso-8859-1?Q?gaTPmIXuvXFf9a+4DlbvJsqIqgcEhyGHhUD3941Bb75FNGGhvKUQ8rLRDZ?=
 =?iso-8859-1?Q?GzZ4S7DjzQOjA6cVejseicfVOn/C2ipsfCHIVXqvnXILdeWV90dqtD4zXl?=
 =?iso-8859-1?Q?SYBoQDOteaVf6JiXarE7wZPVOIPbzWn19LafEr42Gdh5d0FABEkk7aH97w?=
 =?iso-8859-1?Q?mWVXLqO0/eAQ973h+1PQJG+/cabs+1kBbacBobGDtYW0a7Oa1DC1Ujlrul?=
 =?iso-8859-1?Q?Re4tjHqUTEs5F5+1ggp7w/WiJKDzcHLkL4QV+RY6y9TajYpa0ygSvGPvRj?=
 =?iso-8859-1?Q?iHlUpjvBn97VRtS1j0Lb7fkYkscHmM08gBQB7mMRyXHMKur/sLaJ6tTwFQ?=
 =?iso-8859-1?Q?7oCPb3BVqTeO3Pqa7TwMtXDnjDKOWNMFoLWRj95R3ikJyLa9/69glJBoHr?=
 =?iso-8859-1?Q?H9+IfSfSAUIxkmjUr022dhzUqIarZFVZN6TjuKEAdwfsjQ9ypYMtGYU/+A?=
 =?iso-8859-1?Q?uCasIANRtDPEpXLCmDEuWbDdQa7+m8EWx+4z5kZUMkROQUFLfIUyYmilCC?=
 =?iso-8859-1?Q?3OgKAi+kEs5/cbekz7ZtEzGAwCw0fG/Mty/QCI6GmwAwVRS2WzznQXoFy/?=
 =?iso-8859-1?Q?bntDn2hQ+Gm46EYqvdqIoZPayueV0IizhhfD9w7h+A8Shxk2GDnoIwZhpp?=
 =?iso-8859-1?Q?vuHf+CPh+JTs4I6+c1VA0JOmxB/aO3fwLsIrFyeni7xNX1cgJAk3r+qBe9?=
 =?iso-8859-1?Q?b1MvX3XPhL+j4A39vvIZX62maChPRb4zqaJRsYb5PzWgM7pD1nRC0cDhsI?=
 =?iso-8859-1?Q?Cdob5FAWh3iXXK9ATRZSe1QUP4/I19DzHrzYqpGqkqxjY0kbRpL1xyDd2M?=
 =?iso-8859-1?Q?9ASosi0TZgWyBMZWamOxYz5h7RBTeI9zTfx0EwuQVIcHS/nyGg7/lFjJOY?=
 =?iso-8859-1?Q?pJz7rE7yNxiSt+je22Re1+QBaQzum1dCyP6HuQ3qh09TdjTJfaFvViJxjL?=
 =?iso-8859-1?Q?1QL01TqXI35P+7adczx6WtHLeYpuhyEGEw46mAJ262s9NQSL1hNjDP5c6U?=
 =?iso-8859-1?Q?mII7+aes1q4qUQu42F47Xq3BFoEshtnoJ+NHMjzenU0gSTtdO0DuS6/iJ6?=
 =?iso-8859-1?Q?m6ZYur76m7KMVV+Mt+Hbn3lUdTNcWmW8jXTsrZ5M9ax1K6yE0ofBOXG3X4?=
 =?iso-8859-1?Q?P6CjmIfCh5TRRfRrcr6HhselJ/RW3QzdOXhfVxSv/8Gul+dwfWxO3OmWeE?=
 =?iso-8859-1?Q?z5xEDjJgVRG6YDC2fG0gn5epkMOYh0c8Rgc8nZOOF+xnCLlVaaBFU09NcT?=
 =?iso-8859-1?Q?HoVv74DrubvKpaGGn9+DMOCfD7TYVp02q2pOp1ZRM6/kz6DB9v6Z0G5o8x?=
 =?iso-8859-1?Q?bUUTZb5y28FgZttkARuu5lHkghT9muwQycac89+FGcqfiaZyXQJnfJosvS?=
 =?iso-8859-1?Q?sL9zzM5EwVKyDuw7u5cTJKVIDvwa8H5Feyl5qojQH2Q9XejYnenlmPDj6O?=
 =?iso-8859-1?Q?7QUZ5M5Img=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ghqZ3+crTOGxhC8rurCA3uHePuapkPc7Kx1o9NYYuAEiQMmHinLwIS6mxWKOU/ZGzMG/JzWNhmlhoiZ+CjZhINsOs0quOiPgdPZDGcVqdOOLW9g3fdCYZPu8/VFapkc/fXdVm7YHyxWJ4eRGqLon6x6n/IXweAc16DZQpxot3zirnK9hNSBHEXTgoZgPiwelTWxppza8SOL3zpV9UJJ3bhhJEK4QfnXwHw/8Gfo7HheTPavDFEKG25ZT/i5jleX7UfuCqNUioG9Q7yUs5ORIpxYEGLtl3LHqtSLoHaX4rxPqLAApBV2VHIJEghvvnKg5jp+CmvSeRhAcNii/mcxtfw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB066336.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6abc128e-9715-4504-b0d5-08df4ec99fc0
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 10:06:38.5266 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kBVnicRbXBLk2/L6wdaEby/RVYurtIk4FJA9lXKrgB5uTeaTlpHnFGz6OZQY/VVZh3+tTB78S9E0r5r3Otrd5A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8009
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
> From: Larysa Zaremba <larysa.zaremba@intel.com>
> Sent: Monday, November 16, 2026 4:17 PM
> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; intel-wired-
> lan@lists.osuosl.org
> Cc: Zaremba, Larysa <larysa.zaremba@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Loktionov, Aleksandr
> <aleksandr.loktionov@intel.com>; Lobakin, Aleksander
> <aleksander.lobakin@intel.com>
> Subject: [PATCH iwl-next] ixgbe: allow loading XDP program on hosts with =
>
> 128 CPUs
>=20
> Commit 4fe815850bdc ("ixgbe: let the xdpdrv work with more than 64 cpus")
> added spinlocks that ensure that an XDP queue can be shared between
> multiple CPUs, but the limitation of 64 CPUs was not lifted, and instead =
was
> just doubled. So currently it is not possible to load an XDP program on a
> system with e.g. 144 CPUs, despite there is nothing in the synchronizatio=
n
> model used that would support such limitation.
>=20
> Remove the CPU number limitation for XDP entirely.
>=20
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
> Signed-off-by: Larysa Zaremba <larysa.zaremba@intel.com>
> ---
>  drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 6 ------
>  1 file changed, 6 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
> b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
> index 6c022f4ee6da..6562c95746df 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
> @@ -11001,12 +11001,6 @@ static int ixgbe_xdp_setup(struct net_device
> *dev, struct bpf_prog *prog)
>  			return -EINVAL;
>  	}
>=20
> -	/* if the number of cpus is much larger than the maximum of queues,
> -	 * we should stop it and then return with ENOMEM like before.
> -	 */
> -	if (nr_cpu_ids > IXGBE_MAX_XDP_QS * 2)
> -		return -ENOMEM;
> -
>  	old_prog =3D xchg(&adapter->xdp_prog, prog);
>  	need_reset =3D (!!prog !=3D !!old_prog);
>=20
> --
> 2.54.0


Tested-by: Patryk Holda <patryk.holda@intel.com>=A0



