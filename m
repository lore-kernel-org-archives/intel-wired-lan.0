Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4757606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 22:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Clg1IyxO;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eXA70ql4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E92340E57;
	Tue, 15 Dec 2026 22:00:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rfouJE2C3mlY; Tue, 15 Dec 2026 22:00:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AECF540CE1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797372015;
	b=VI4O171FvJSbfd8F5gl6Kr+VqnHvigDoBTucVmQ+CEez4QqGWAxxVjBvpD4FE97iuGDO
	 kNs8M10nIMtrNiM+ixHYq/OG0tqoSsYnGx8DDwCzp1/34Bk8BoGF33EbM3kXhsq/vDBA+
	 nC/oZClnh8Si4ZyDL5bPPiP0UuIVIMuS8TcTzjNjxUBS8ryQyDGZNZeNPjx2ZY7W+bKAM
	 rfZBbgeTQ8CspdjZ6IZiBR8IqpM+Y4dx5DKxlWzfhmkCqnUr29F87IXqV7zs/pewpJqRV
	 xISyckXqrXkgWPTzH/0zjWHPOCsB4Uqyj/oPnWNTNK6md9WCXeL4EOf+SAqMCLwchNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797372015;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yVaTYYhlLQl7FYSprHdN6MyFDBhF3uoq22nDx/bjlfI=;
	b=o7EzdJ23N3luEcy/Om7FiROO8blkPvhgFoSO99yxGBzmpk+ftygXxY+rlE3+RUL2bF0c
	 g9Jli2cbwEK6zFBAl6e73YCqcQgbKtBltkxMI1zOfRqKQNxK4lBfEKnty8IvzDlj/Sy2E
	 ya8JqAPRH8Yp1rig790irkvNuMZ0LdNXx2p0cBY+yfYP1dAKS25WJw1y+xYIEo8N+UuV+
	 ncqf3evtRYTggpGAigAMhH2c2mlsBs/U4dH9VBDrx16MNVfquMqHnOZnuOaST5vcguXEw
	 8cEzEzeFCHgNAhOiGS4WSoj0GP1h8erJCRK29BRwD8FFf8n9xf62LpRSc5Vn7MGBYEQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eXA70ql4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797372015;
	bh=yVaTYYhlLQl7FYSprHdN6MyFDBhF3uoq22nDx/bjlfI=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Clg1IyxOB8jGIgM5WNNQl29YbfiDECfqyobylfiv8yXu8m3G33Heqp6wONFIbgmx6
	 KzDU8ATnE5WmFXP7S+fVi7TBXNhQN6Y/XPTx+VsdDdckFpE9Cu7gP0PbESTHCtyC5/
	 F+SaWt3DcmOVGsunZBV97iJJ5OpyOlIks6/YUB9+8o8vTQl9BFeoWGUG2fyR2gdYhP
	 uO+YGln6Hj/hhhefO/mFez6sLF760QI94mG6s1fHUMAQd/rK1Fw5WmSRSw3bXSh4nt
	 N32LR41mA7OvD1NB6YQ4p1xUfGV8ftVc6ejJSsdN3ZxdbGpSEunf138o13auN18EJ7
	 BDViLm2pf43dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AECF540CE1;
	Tue, 15 Dec 2026 22:00:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DEAD9D7
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 22:00:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C1B0B40E2D
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 22:00:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ewHVv28j5uDg for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 22:00:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B731040CE1
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=eXA70ql4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B731040CE1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 22:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797372014; x=1828908014;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=yVaTYYhlLQl7FYSprHdN6MyFDBhF3uoq22nDx/bjlfI=;
 b=eXA70ql4592GN38nhybhFMciPcrfT035a+0vMDCldH7g0NiVZ1ItXACr
 nTEWQ/QG0CbLb+eIT7jqr6YgURK1UU53Vx8PTR/4ByiNDqRPAr8SvRbdH
 OFVLjW9wRbtxO3OEK7XceZZt4OQVsu7gkVJ1s0U3VQmXN3UJQypa6o8dR
 S3dzFZ03QE501eEpZNrk8w3pEWzUsBwaNA7/60O1T+psALWOAeu72aK+Q
 fIRxehhUvc4ROZPZcBzsQ6q2Qq3i4ELj3R2NZqVJgRY01ZUfbfA0DY6lv
 tbZBVsYEDg5J48yb9WRTteosL0EsSPbi4GfV1zCQHbVSn92tky2z+fMhf Q==;
X-CSE-ConnectionGUID: sddGmshyQduAAe+XL0GRLg==
X-CSE-MsgGUID: sAdiPfnDRAiAyumfWVNHlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6369276"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6369276"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 14:00:13 -0800
X-CSE-ConnectionGUID: zp2lbC2eRviSbvfefFX0VQ==
X-CSE-MsgGUID: /vhdLrnYRbGIEsJSUA3R+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17815981"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 14:00:13 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 14:00:11 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 14:00:11 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.29) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 14:00:11 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by FT1PR11MB422970.namprd11.prod.outlook.com (2603:10b6:170:25::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 22:00:09 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 22:00:09 +0000
Message-ID: <c13802ec-bf9b-46e1-b0fa-7e75bbe4e11c@intel.com>
Date: Tue, 15 Dec 2026 14:00:06 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v5 5/5] ice: use struct timecounter for E825
To: <sashiko-reviews@lists.linux.dev>, Intel Wired LAN
 <intel-wired-lan@lists.osuosl.org>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-5-04afed17f504@intel.com>
 <sashiko-outbox-269715@kernel.org>
Content-Language: en-US
From: Jacob Keller <jacob.e.keller@intel.com>
In-Reply-To: <sashiko-outbox-269715@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0203.namprd04.prod.outlook.com
 (2603:10b6:303:86::28) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|FT1PR11MB422970:EE_
X-MS-Office365-Filtering-Correlation-Id: 34dafec8-f1ae-4bb9-eab3-08df5af6c91d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261021123027099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|4143699003|5023799004|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: hQI0yfTl2Qmahsayp/zdpZBFUgI7NtABZb03qnMxNQ1Niu3z9KsSxZjHKs0WD95pOxZN2dMQHI3y4N9XRFfav7+gkQGg3gBSXzoV8bUba6G2zQEtnvVExviZpl0v4h35zKG+uimLF3vjoLplO1wxq64f4ab/FdoI57VQMp62nax8HDQz+oV+dWXA0NwYXuTz5M+nJRzAgprKmV9uQ7pP83OrahJKo9KnmL+5I1UB20RCvJGmvNwXKj873R0pVh+BEeaUnJiWQ/hGJ6wbP7ZNZBMkiS2qQxOjn/YmB0vEqqBdn8UNRxckd1DkZvHBSwyruHXuIN+D+ZszNF7p4FefXajc3pJe4+B1So7B5n6jmNHipWJrLpHFS46RG4Y/+yWb3dxxBHKIDyBAaDP5o24q957UmQMXfR+Hfsfp1O9mekZ0erJJJpQWnvyhqggyi6hitA/YCDPTrtRnOazu35ZvwJTM2a3FHUY1CJYVpQemKIzTLYB/Y8GlEz1PNEQc8PXE/Ruk1CA0pSmJ2mtSXN7H79HgquHejmcHJSNXscbndB0d5emrmfjtsPDG0Q5f+fG4pwvMQfxSutos28ExvaQ0dMWdZ8m6CzzIRWL5PqALOFP06eIZUzTzTSwRn7/TkIAqvMOu1RFMP9dZtio/CuZvzMFjiX8/mskfrsY3cLS+LR0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR11MB8451.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(4143699003)(5023799004)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WDk5d0doWU0wU1ZZMDFCUFY2SHR4NjlTVEdiUzhWZFVQTzNCUmI5N1hOVlZW?=
 =?utf-8?B?Qy9WVTZCK1RyVkg2TFp6clJ2MkV3ZWhHdThqbFhCc2lPTDh4VG5td1hIQ2VT?=
 =?utf-8?B?dXJCREphSzI1eXRUeDFyeU8veWZqQWN1SENxWXd1OExHLzI2VXBUNSsvd1hr?=
 =?utf-8?B?dnptcXZNRFFaTHZHT2svcjR3NVBVMUc0cGtDNjlPaHg2R3Jsck1CWVVjZWhU?=
 =?utf-8?B?VWh6ckdTV2VGNkRTYURsQk1TVmpMSzdQeU80Y09uVC80RDdxYTNHRmIzT0do?=
 =?utf-8?B?WS9iMXlYVXE2d2k4TkRzby9kdkwxUVdmWDlMVS93cE02R0ViQWphNTZlZmZl?=
 =?utf-8?B?dnFxNDNPOUhTV3h3b2xOMjQvbVF5aXZpS05TM3BUcUd6cGoyNkN6U2xoYnIy?=
 =?utf-8?B?NkFqWkViNU4yb2hUQjFIVEMvQktTMkRZN0JpMHJ3Y0k0emN3MTBXclVBQTRD?=
 =?utf-8?B?OUM2cFUxb0tnQ285Z0VRdDk2aDdQcS9qZ3ptN0I3MFdVaUNGeWUvajhNeG1E?=
 =?utf-8?B?dlExV3YzZDVxTkFsUkdxNGVSMVRKL0l2MnVwSEU0eFl3YmMvei9aM0R4WEVy?=
 =?utf-8?B?QTQ4ajZYZnd4S2JVTnFFRnRtUktPbTBvSHRJTDVqWVl1M1JKZ3lJcm1DcWIy?=
 =?utf-8?B?WXd5UG01c0tpd0F2dCtkS29BOE16YmVwbklOOVhMYnFWS2NkMks3bjZieG1H?=
 =?utf-8?B?eWd3dTlVRm81b0JMZ2Jqa1RnOW85Z1dKRnRWNHZnS2pBL1B3aWloSkh5Y2ZN?=
 =?utf-8?B?Rk8xQy9DcmxDZlFoRjFhY25jVFRMNUkyaElPRHI5YnFQWVdlaTVxVnVuV2pl?=
 =?utf-8?B?N0VsU3hXU3NSTFJWY05LbEhQK1Vua2hpM2piekZpcGFOYnhQVU5mN0tHek9B?=
 =?utf-8?B?bGFiV0ZJMHFkcnhQdk5DaXRocy9NeG5xL1VrT0k0dy9KYURmMEpqb3UrSGYv?=
 =?utf-8?B?c2IzcEZueVJSSWhPenpITVFucG1GRllEcG9NS0MwOHFzb3dYTUNISXR0L2Vl?=
 =?utf-8?B?ckViQlZpNEZnaDVHVENoNmI1SkFQb2hrbkc0cndOWEdpbXdxenRVTXNOMHdy?=
 =?utf-8?B?UXdYdjF5dTlBSzdVOC9YclpXR29XTkcyZi9oeThGWGdHWjZQMDRlQytzMk1E?=
 =?utf-8?B?VXdtendDMVVGbjBjQldMUTZQVmtmUFpNbFhLVGhnL0w0VXdUWE5TUEY3Q2Yy?=
 =?utf-8?B?STFaU082MVFLTzZ4RnYxcjJtM2RQRnp4ajlkS1JiM3I4MUFmcVg5dTR6U01M?=
 =?utf-8?B?RUlwOE11OWpGZUtJWDAvWkZBanFHTzM5NFg3VmFhQTIvSFNLZjBURjI0S09J?=
 =?utf-8?B?dEkzQUFuRmlJUVFmRzEzQ1Q4NnBqZE93Mk93NVlEODF3QmJCc3ZjQ1R1b2Ew?=
 =?utf-8?B?WmpkaDRSRDI4cDgyenhaWXVyWWM3VS8ycHAyRGFscU5teDQvanpmOEEvd3JB?=
 =?utf-8?B?b21pMmswR21ucWhyM0lFSXNCRnByYzl3UzMzS01OUEtxbzYrN3RJN2MydHR6?=
 =?utf-8?B?MzhUcmlzeU03UFBXMFUzZmFmZU8yZnU5alBSTmpyTDZSWFZML1Q1Y3ZYdCtz?=
 =?utf-8?B?bG1obEEwUE8xK0FBMDhUQ2VHSmo2R2VzMWhkeGFvODNZV1UrQnNsWERIUUlS?=
 =?utf-8?B?SnNuSHhKb0pYT3MyRHdIR3NVZU1WWjVXZi9GcTZ5dTdVSko3WGpWQkw0dmda?=
 =?utf-8?B?NE5NSGl3SkFaWjg3WjZwOGNaV1lsa1ZpallRVWRibUdvSHJsRHAyUWNqOXo2?=
 =?utf-8?B?OW1tb2h0ZkpEWU5TOXNwM21DMDRQWjhXZzJDUWMyQkd5alFHTzFmbGlkaFRY?=
 =?utf-8?B?REhJamZBeWFvYnhkRHBDcmJzZC8wS3Y2MHcxcVUraWYvdGNSWmRtM25BRFZi?=
 =?utf-8?B?K0FmajNKL2hrMHhpZ2MxbU1obFJ2WjQyam9ld1BjajYrRVpQQWIzN21QMWdK?=
 =?utf-8?B?cm1PQ29kOXA1YlhwTEpNYVBva0kwRlVtL3BMVFFlSjA4R3BPNUFxR0dVZ3Ft?=
 =?utf-8?B?Z2xxcU04UERhMDMrWDZiSDhJS0lPRUhsN21kaEtYdVZHd2xvNFZHSDRudlpj?=
 =?utf-8?B?a2dTdVVkYVFHTnk5c1gzNWRKczI5VnlLZ3RQZzk4RDVuV2llOFc2SFZjUDRK?=
 =?utf-8?B?MXdibDlGZDNFZ0dVT1ExS2MxVkU5RHk1blhIMmJ1V1R3Ni93bWpDTEhyc3c1?=
 =?utf-8?B?QlN6aTlyT1h5Z2d3WkNIWnE2blJYMEJma1VsbUNXcmVwVzJLUDdhYW02dHhJ?=
 =?utf-8?B?SFFlbUQ5TGhzb2pldlhjcFRRN3BxbitBVTVzbDk3UTJuSk4wM28rWEM2dFo3?=
 =?utf-8?B?TGNLQTRUam51SlN6ZFBndVY3d3hoQ254akdSdWlJcTE3YjFtcVhsNjdiTW04?=
 =?utf-8?Q?qUG0F/Xu0MzUtmNU=3D?=
X-Exchange-RoutingPolicyChecked: SUsALSu2MKXHAths8pIrDt7Z+NfanSczZO1IouUb/HxFUxw+SMy71bRYDyX4UgykYLujYcDdttOD3ZExwO6CR2wTAbINq4z3JDbgLZ5ySEKtRoRHGs3RNmVRN/TImrhsUMxRSYpPXcHBgK+pY9VFwooju+QT8KVuA1iWM3nzKOpfByo1dPlhl4GephvwNcQ4NuK2Ui1Ugy0i3AlOsmjhtcBVqZGLqMKKRruNyfBDDRq8ZvDOT1v+bcA+AaeXpHn2oj01tfiIhzFmqEDV6TjFVspSMe1tk5IYLUaAGlLTcTmOBXSTxvRhX+maLtWFb662py5nrIMlqBK07euwNGqstg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 34dafec8-f1ae-4bb9-eab3-08df5af6c91d
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 22:00:09.4761 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Aax4Xpo7m7jKPfLEvpB4CBwQc/G4yeU3jIdYWYyrDBdwcwpMpHmLfV/7t+4TFRFPU5AwkPzsFgbVQbqn8/RUYOUp3cu/DtB5V7iFKnQPV5M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB422970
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/2026 4:37 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] ice: 32-bit cyclecounter mask corrupts 64-bit PHC phase on
>   >4.295s gap

This is known limitation of timecounters, which require that they are
updated within their period.

> - [Medium] ice: unlocked ptp.state TOCTOU in ice_ptp_settime64_tc() and
>   adjtime_tc()
> - [Medium] ice: race in ice_ptp_gettimex64() and
>   ice_capture_crosststamp()
> - [Low] ice: struct ice_phc splits legacy Rx cachelines and loads unused
>   cached_time
> --
> 
> commit bc625eb12a67a670d2988a1d889b8d4515c1f6f3
> Author: Jacob Keller <jacob.e.keller@intel.com>
> 
> ice: use struct timecounter for E825
> 
> This commit switches E825 devices to track PTP Hardware Clock time with
> struct timecounter in struct ice_phc instead of adjusting the hardware
> clock directly.  It updates timestamp extension, clock get/set/adjust
> callbacks, external timestamps, periodic outputs, cross-timestamping, and
> TxTime launch descriptors to apply the timecounter phase offset, and
> disables VF PTP support when timecounter mode is active.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
>> index 29be4c7c7d930..469b1fa86e119 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_adapter.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
> 
> [ ... ]
> 
>> @@ -60,8 +72,18 @@ static int ice_adapter_init(void *priv, void *init_param)
>>  	INIT_LIST_HEAD(&adapter->ports.list);
>>  	mutex_init(&adapter->ptp_lock);
>>  
>> +	adapter->phc.cc.mask = CYCLECOUNTER_MASK(32);
>> +	adapter->phc.cc.mult = 1;
>> +	adapter->phc.cc.shift = 0;
>> +	adapter->phc.cc.read = ice_ptp_read_cycles;
>> +
>> +	timecounter_init(&adapter->phc.tc[0], &adapter->phc.cc, 0);
>> +	timecounter_init(&adapter->phc.tc[1], &adapter->phc.cc, 0);
> 
> [Severity: High]
> Can the 32-bit cyclecounter mask permanently corrupt the 64-bit PHC phase
> when more than 2^32 ns (~4.3 s) passes between timecounter_read() calls?
> 

This is why we have a periodic task scheduled to prevent this, and the
reset path uses a separate mechanism to restore correct time after a reset.

> ice_ptp_read_cycles() returns the full 64-bit MAC counter, which
> timecounter_read_delta() stores verbatim in tc->cycle_last while masking
> (cycle_now - tc->cycle_last) with cc.mask before adding to tc->nsec.  If
> more than 2^32 ns elapses between periodic updates, tc->cycle_last
> advances by the full 64-bit delta while tc->nsec drops the upper bits,
> permanently shifting ice_phc_get_phase() (tc.nsec - tc.cycle_last)
> backwards by multiples of 2^32 ns.
> 
> This happens deterministically on suspend/resume: ice_resume() schedules
> ICE_RESET_PFR, and ice_ptp_rebuild() skips ice_ptp_rebuild_owner() for
> ICE_RESET_PFR, so the first post-resume timecounter_read() spans the
> entire suspend duration (or sees GLTSYN_TIME reset to 0 after D3).  All
> subsequent E825 PHC reads, timestamps, and periodic outputs stay offset
> until a manual settime64 or non-PFR reset.

Suspend/resume should probably do something here to fix the timer after
a resume.

> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/ethernet/intel/ice/ice_adapter.h
>> index 9bddf30e9430d..fa910c2a4b533 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_adapter.h
>> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.h
> 
> [ ... ]
> 
>> @@ -59,9 +71,14 @@ struct ice_phc {
>>  	/* Legacy timestamp extension fields */
>>  	u64 cached_time[2];
>>  
>> +	/* struct timecounter fields */
>> +	struct timecounter tc[2];
>> +	struct cyclecounter cc;
>> +
>>  	/* General fields */
>>  	ktime_t update_time[2];
>>  	seqcount_latch_t seq;
>> +	bool use_timecounter;
>>  };
> 
> [Severity: Low]
> Does placing tc[2] and cc between cached_time[2] and the general fields
> split the legacy Rx timestamping hot path across two cachelines?
> 
> Previously struct ice_phc fit in a single 64-byte cacheline, whereas the
> 104 bytes of timecounter state now separate cached_time[2] from
> update_time[2], seq, and use_timecounter, adding a cacheline touch per
> timestamped Rx packet on non-E825 devices.  In addition,
> ice_ptp_extend_32b_ts() loads phc->cached_time[idx] unconditionally before
> checking phc->use_timecounter, pulling that unused cacheline on E825 as
> well.
> 
> Moving the general fields next to cached_time (or putting the mutually
> exclusive fields in a union) and guarding the cached_time load under else
> would avoid both extra cacheline touches.
> 

I can check at re-ordering. I'm not sure a union would do what we want
here since it could still be too far split.

>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> index db29adc750770..6691f3f92904f 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
> 
> [ ... ]
> 
>> @@ -1980,6 +2153,9 @@ ice_ptp_gettimex64(struct ptp_clock_info *info, struct timespec64 *ts,
>>  	u64 time_ns;
>>  
>>  	time_ns = ice_ptp_read_src_clk_reg(pf, sts);
>> +	if (pf->adapter->phc.use_timecounter)
>> +		time_ns += ice_phc_get_phase(&pf->adapter->phc);
>> +
>>  	*ts = ns_to_timespec64(time_ns);
>>  	return 0;
>>  }
> 
> [Severity: Medium]
> Can ice_ptp_gettimex64() (and ice_capture_crosststamp()) race with a
> device reset or clock step between reading the hardware counter and
> calling ice_phc_get_phase()?
> 
> Neither path holds adapter->ptp_lock or retries the hardware read across
> a sequence counter, unlike ice_ptp_gpio_enable() around
> ice_ptp_cfg_perout():
> 
> CPU0                              CPU1
> ice_ptp_gettimex64()
>   ice_ptp_read_src_clk_reg()
>     /* reads pre-reset uptime U */
>                                   ice_ptp_rebuild_owner()
>                                     /* GLTSYN_TIME restarts near 0 */
>                                     ice_phc_init(phc, T + 1s)
>                                       /* phase becomes ~T + 1s */
>   ice_phc_get_phase()
>     /* adds new phase to old U */ <-- returns T + U + 1s
> 
> A concurrent ice_ptp_settime64_tc() or ice_ptp_adjtime_tc() has the same
> window, pairing pre-step system timestamps (or ART in
> ice_capture_crosststamp()) with the post-step phase and disturbing PTP
> servo synchronization.
> 

Hm. I'm not sure how to fix this without causing other problems. We have
some work to try and add proper state locking around timer commands
which could hold the ptp_lock for this. We could potentially do sequence
counter retry here.

Though.. I question if this race with clock steps is valid at all
though. We never directly modify the time value in timecounter mode. So
whether we read it before or after a phase adjustment is not really
relevant. Either the gettime call sees the old phase or the new phase,
and we adjust the measured timestamp accordingly.

The only potential case is a reset which (in theory) could have us read
a value and then have the timer reset by hardware and thus have a
significant jump if the wrong phase offset is used.

> [ ... ]
> 
>> @@ -2036,6 +2212,44 @@ ice_ptp_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
>>  	return 0;
>>  }
>>  
>> +static int ice_ptp_settime64_tc(struct ptp_clock_info *info,
>> +				const struct timespec64 *ts)
>> +{
>> +	struct ice_pf *pf = ptp_info_to_pf(info);
>> +	struct ice_phc *phc = &pf->adapter->phc;
>> +	struct ice_hw *hw = &pf->hw;
>> +	u64 ns;
>> +
>> +	if (pf->ptp.state != ICE_PTP_READY)
>> +		return -EIO;
>> +
>> +	ns = timespec64_to_ns(ts);
>> +
>> +	mutex_lock(ice_hw_to_ptp_lock(hw));
>> +
>> +	ice_ptp_disable_all_perout(pf);
>> +
>> +	ice_phc_init(phc, ns);
>> +
>> +	ice_ptp_mark_all_tx_tracker_stale(pf);
>> +
>> +	/* Reenable periodic outputs */
>> +	ice_ptp_enable_all_perout(pf);
>> +
>> +	mutex_unlock(ice_hw_to_ptp_lock(hw));
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Can ice_ptp_settime64_tc() (and ice_ptp_adjtime_tc()) race with a reset or
> PTP teardown because pf->ptp.state is checked outside adapter->ptp_lock?
> 
> Neither ice_ptp_prepare_for_reset() nor ice_ptp_release() takes
> adapter->ptp_lock when updating pf->ptp.state, disabling periodic outputs,
> or clearing GLTSYN_ENA:

Hm. At least disabling periodic outputs should have been under lock
already...

> CPU0                              CPU1
> ice_ptp_settime64_tc()
>   pf->ptp.state == ICE_PTP_READY
>                                   ice_ptp_prepare_for_reset()
>                                     ptp->state = ICE_PTP_RESETTING
>                                     ice_ptp_disable_all_perout(pf)
>                                     wr32(..., ~GLTSYN_ENA_TSYN_ENA_M)
>   mutex_lock(ptp_lock)
>   ice_phc_init(phc, ns)           <-- reads disabled clock, overwrites
>                                       phc->tc and phc->update_time
>   ice_ptp_enable_all_perout(pf)   <-- re-enables perout during reset
> 
> The same race occurs against ice_ptp_release(), which can leave periodic
> outputs and E825C CGU 1PPS re-enabled after teardown disables them.
> Checking pf->ptp.state under adapter->ptp_lock and serializing reset and
> teardown state transitions with the same lock would close the window.
> 

This is true, but it is a pre-existing issue with a bunch of the PTP
callbacks. I have work to address this but also do not think it should
be done in this series.

Thanks,
Jake

