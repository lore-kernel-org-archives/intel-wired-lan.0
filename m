Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FF9606A329
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=2t29zatA;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XLHOaLF3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3C4560B97;
	Thu, 17 Dec 2026 22:26:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nd7wqj6BPUTu; Thu, 17 Dec 2026 22:26:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 46CBA60FDF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546385;
	b=YzBTlWD65+tINp5usIqAXl0Szx6Zq7DGOjVKyitXsv0RUUIu6m5Jyhx1oeZ5gp/UBSZg
	 ru0eZ1ckRir1TKV9BnKDD5jiZx6SG3ZeG84YejaGFf2Fh/Pzo5HFHHmfisuDFoKBlBOHQ
	 TJN0nLciAYyGdQgv0aNyBYdIDORt1pWhicpuq6YHZYqJfpiK7id67YhFBiFbExSI0QPQB
	 +mkK6WgOD/GxCcht6iFOar1e1mSZTG5gyyYebLIO9ktSh49gRxUNQyLx98HBuAPPgzBwP
	 N03IGo+4Vvw4cq7Zu8hKw7+xu/QCFPs0iKbV9on1kRF3QWdtgPtikiNOkB7DQZONNuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546385;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:Content-Language:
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
	bh=v/y2bOGsr1/knwNgnmUilaK0NF049B+dwpS/CF5Wm3o=;
	b=Q3et0OBzWRJJnh6pHYw2DOI9h8xFjj+QhjbF0pG67/djmDenAwr69xzHzHQHjjSPon5R
	 +p2CAYPhD+M75KwaSeOc8K3EsT9q3oz/GsMHqskZBWMT95OmmlrwLfljK80KsuiFvK5w/
	 4JY5bSz1tXm+nwjh8s9Lz15PoXmwZjC7lSU72eXL7soAzSF8yY28a+iMARAcKkIFjmomg
	 FnCT1eKRCa7AIMsqNaLLY4WcUAWTcBOz24Q19nTBjMcQqNN4JmAPYHMPMtZx2VBxpynvo
	 Upat8d/BMdEarMYhfKQfIfYujdncieG8gdwpCQxZLG8GJ1QMIZqlGnAlkpHDxv3Z97A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797546385;
	bh=v/y2bOGsr1/knwNgnmUilaK0NF049B+dwpS/CF5Wm3o=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=2t29zatA2FJpBSgFOphLr0zBdKLLVyl/TzmDj+xF/bZlBI33ayIr5V9OBQ+cF4B6v
	 xRu/kk2Zr4hmO+H1NQRCQ/HOi+ZIqNSUi+jWHoI4H04/xrbjln1/0USchwWp5jBm4C
	 yQ/dcUuqa/EiyIDsVa++2nUVzPO+0PYHmTw1qoVpQhyeP9LMOwas4qPeFIqz9ArrAM
	 vUv0Kp56fQuxfpMXz3nmlijAiTdiJ8sERpVX9xBugV6upDiPWzGGzbd+tTb/WAb8zB
	 n4RD0I5qtEpQ2M1AY3BGmWWZ1vIzp30QMRHFHzh0VGEZuTBKoG+CbqG1XaqNzAb8sh
	 jiOpd8z8K/rKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 46CBA60FDF;
	Thu, 17 Dec 2026 22:26:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 14284D3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 22:26:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1102A82272
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 22:26:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pzd3fax_ETSa for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 22:26:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2C24E822BC
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.9
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.9;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=XLHOaLF3
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2C24E822BC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 22:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797546382; x=1829082382;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=v/y2bOGsr1/knwNgnmUilaK0NF049B+dwpS/CF5Wm3o=;
 b=XLHOaLF3d21NMOVo4M6U2CslmTFKg7d3PcE/S7tqpDFKCLqzuW87wqtB
 WiyegT1rVNACpyk0Jv5Sr4PiEHYQmnMI+P6OA2KR4HuKm5+gwvclYtFQw
 2LgJ92zYWztF183zsg/EqdBre352rQwddtZ6o4f7xmUn+dOxmxk/Oo6Em
 BP2QcMdwpmlr5y0pjQJMTjCT5nxEt1NJoufvWtdLv2v4BIo4S70h/HTQ8
 b0ZoSbDI6WYNiNv0u/o5Dfd+oP0ZSaVrJMaCbtl8EqYDYzl+ttfq19EjF
 4WHOFt8dYYXk1QJ2dYgehTp9ft/XtIEIqzbwa+OPu2K6IHdQFUNxeVijJ A==;
X-CSE-ConnectionGUID: jUqZm/dkQ3+0Uxf4Meo1yg==
X-CSE-MsgGUID: y68sTsggSoWzw/AI2kvshQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6562397"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6562397"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:26:21 -0800
X-CSE-ConnectionGUID: IWBNYL8yT1OTX91jZe9szw==
X-CSE-MsgGUID: TsAfi6pVQXSK5cjQuGoyVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19518352"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:26:22 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:26:21 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 14:26:21 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.57) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:26:21 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by DS2PR11MB419170.namprd11.prod.outlook.com (2603:10b6:8:3c4::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 22:26:18 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:26:17 +0000
Message-ID: <c525d1d3-678b-4205-8dd7-b2f416be18c6@intel.com>
Date: Thu, 17 Dec 2026 14:26:14 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] e100: create the command block pool before
 register_netdev()
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261211093430.605277-1-yuanfuxie@stu.pku.edu.cn>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261211093430.605277-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4P223CA0006.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:303:80::11) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|DS2PR11MB419170:EE_
X-MS-Office365-Filtering-Correlation-Id: 24b9a7b6-36e1-47a0-959f-08df5c8cc3f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|261009223027099003|6133799003|22082099003|18002099003|261026121527099003|260925021311599003|260925022911599003|260925021911599003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: OfCn85ltuKErDvT+EglRx2pkcwDrG8je1cnk1CEwfPSdldt5BvVXo0VEKSypepgK4Zg8TogblzEiH5YNJUimXtR0Vj+ZO5GyyEKEN9yeEKYD3iOkTzulZy8O1DTLo3DUooBzqtpVPrFsXQlK1m2o1rO/bbiXalbzTNH3z17GdNMmN2MYbf+gtY1t2N/FzgkKaIX13kvEpAzwWMrcJHyWiqvudbhB+jgYzZjqPA5ypC4ZMD0rzkm4DNDIzrqPnLSV6q1Fj9GtlmHF19KAKTVOkN/pfJ7VJDBE5bT0mxSs5V8Yf8P0LnJjxoCg9QVjRYOscqfSHHrZnko1DL0VLxHigOb2AVsldTk625GhurwNUDDAVEqfHEH4PWZHR3kYM+WvvRfXkMcmlM6wLO49ZP2j9PcxfgE0GqUJfvY6e2fauGgSuXG7WonepqP5afVy35q12J2xiWdo8/NEDaDAkzU6mvCq3eKd8XQKZvwHKcuz91DbFr2u3RltUZcEHwe0XfNiErXccPGkNBHvpNGkzp2S8mRO6KspI/Cl2+EZURju5BGeNo+oxPyQusJf5H8fJDbwtHxl8ewo5i0GWrlMGDRUeKCQ+K64VFWeZ8PVsIYbYv9Ek1ezz/5ZXa9+jrqnG2YwIZn2AhebcFogW8+W+N7bV4GqX2kJbTTZMS5jNN/e508=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026121527099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SHNvbXFRTm1rNHpNQ3RFQksyMXFCUDFHT2pEV2tKVjAwRWE5QkVxdmVTak8y?=
 =?utf-8?B?TVhCNmI5N2NuVkVaVnBPZFp1bHVQbVU5T1RpRWVUMzh2NkYwc2R4bWZHTTMv?=
 =?utf-8?B?dU95RUJPbmpJUlBnTzMwQ3VQTWlvb1ZlR09xUytQMzNJeHJUS2NHQkdJMXZ6?=
 =?utf-8?B?bEp0eDhFU2ZJMk13OVovQTQyVjJ4NmVNc1pGaW9lVVFIZkNUOTY0YkxzRnVD?=
 =?utf-8?B?SEhzZjhoNjRJbWRlU3BRRjNRaWE3VDdlUXJVSk1LTkt6cE5aeHplQ0JmME9P?=
 =?utf-8?B?VnczVGZEZ2hCeG1ZTkYzdktpb2VibWQ3clVuYUppY0dsdTBRY3RNTDZrbmdJ?=
 =?utf-8?B?VlUwT0JDM1VqQm93QVVXcjBXVG5WZHlCc0xsKzkydW1lbWhPSWtPd2FIUTc1?=
 =?utf-8?B?M0pHQ2NkVDdzdDRMcWtJTGRtM3IwMzZ5RGpvRUROYU5aZE1VaXM2V2djemJD?=
 =?utf-8?B?ZXpUWkQrMk83akZFZ3pvRkxvUUwvZElCNDNzaTNCWUFzTUpCMVJUcmFIWHA1?=
 =?utf-8?B?dlViRmt6dnVPeWwzT0QvMHRmN2FyeG9vRDFKeHZkZzdhVzRCdDhvbWlYblFS?=
 =?utf-8?B?blBBYkxtOXNyREJDNElaeG5OV1VGQ21jTGZOTndlYUptQ2lLYVdZTnpDZi9k?=
 =?utf-8?B?Q1UrM2N6eUgydkhaZFRWWVpOU0NxeHg2aU5GekE1ZytDTXJTVG1lUHdiUU5Q?=
 =?utf-8?B?Vm96MWxuREthbDcwdmcrSGM4amV6ZURicTVPczRvVXFBNmc0TXZtTFBHNUo0?=
 =?utf-8?B?U1VlRlVuNFRlWStQYnhXTTNuYlJlRUxDbENDSkdnMmUwTU4vbGI5Z2c0dDU3?=
 =?utf-8?B?enA3YkZPYUNZUlhuNGxsbHZsNXNwd01aMytXcXBUTjRUQml6MGMvb1dpbHQ4?=
 =?utf-8?B?NGZ5SUtRL2VhRmNjYWM0WjhzenRKRkJqandnSkFxd2tINHd1N0lyNGt5Z3dv?=
 =?utf-8?B?eDl4TEU3a3B2UWlJcUV1d1JuZVR5V3FTWlVEQythTGJnTFdlbytQU1hwSnFq?=
 =?utf-8?B?OXVIcHBQNFo1OTUwTittd2VhVUhDU2tpZFhnMzZsUTZERDFhOXJCNHZlVmtn?=
 =?utf-8?B?dGN6bFBPSzRwNjBDdkZYZFhscnNQejh3QU9YRkQ0UExJektaZDVZL2hxaCtv?=
 =?utf-8?B?VGsrbm84WVV5SHY0eTJleVZBNDYxVUdxeExZcTdDbmZtS3NKcmo1cUY4cFRC?=
 =?utf-8?B?L3Y0TEJ6MDRhTnRpTW5NQUdrQlNON0ZiK1dxZ3lWMVF4MHhXM0J5L1hwQWVG?=
 =?utf-8?B?dmlPeCtqemtlV2o0UGxocVV4SDlsOExDakhnQzlVeWRxcDZKdzZxK21ZU3ox?=
 =?utf-8?B?Njc4RzhkbWlYVkNsbmhxSFdBdHhBdDE2dG9wdlZlV1h4WXlyRVhRM2NjNEVr?=
 =?utf-8?B?eEJKWGNHSWhrL0hxT1hSOWoxc1M0ZlZ6ZVZzNEhkVWFaZnFiTEEzWGtCTnRl?=
 =?utf-8?B?YXZ5R2E3QW53VVlETzVvUlZqakkyVkpGME1ZUWszdHIwK21KYmYxZkhBa3VH?=
 =?utf-8?B?ZnprSm5sRENSZG9HVVBBVWV1Z0sxNUNZZUFvamxlbEFKV09UVjhackJWdkY0?=
 =?utf-8?B?TWtKVENManRaSU1DT2F3clRSOVUrdnVZL3dmeWZLbzZhUlB0QTgvK0hremZq?=
 =?utf-8?B?Sk9TaXVTQmVlUm5BbFZCQW9qajhUOTF0RFZXUkxSTzd4aEFoWFlaanJiMWp6?=
 =?utf-8?B?Y1pWb3orSDJnMTYrcWdNazRrcGtaMzJCQTVVVGwySWE3TG95YWxQeTI2TElz?=
 =?utf-8?B?TURnWlh2cWtmbzZ3b1BTMVM2SmxLZ1J2enhqamE0TGFmZFhsK1QrQnRkSEtv?=
 =?utf-8?B?eXdnYVUwMStvM3NkQ016UDNnb21mc2psTlIyZXBVaUF5dUQvUEVvQ0pQUFRI?=
 =?utf-8?B?YnB1OHE0dFhXQXEyT29TMHp5R3UybzJXQzNBb1FqZ1dPZ2d4V0N1NmdIMTBH?=
 =?utf-8?B?VHBnUlh3ZjVSWDYrUEpSVTBySDRuc2ZGNS8wYnNMNWtHTmE2UjVUWVQySks0?=
 =?utf-8?B?VVZWSEZycklqWDU4ZzZPOXBxU2U5ckpBbUFHZ09WOXpDemtXcW5WR0Z5RjBE?=
 =?utf-8?B?ZWxuWVBndXJPSSt5ZkJ2dWpHcUJJcFQ5SzR4THhkUWpkSitLRHp5blRybDRx?=
 =?utf-8?B?NFNwVVdrMENzMld5NHQ3bld5cHFHRmlmYTg4cU52ZWRjOURGRVk4UHY2NWRq?=
 =?utf-8?B?N3B0S1dPRVJ2Q1pJaGhVTDNRYzdGNnJHM1RtVTEreFlnSVVoNWZyWVpXaTZU?=
 =?utf-8?B?eGU1R2haT0JMWmVVcy9ySmpEaDk5QndkS2Q4dVNUekN3MW5zYU5JWmRSVEtl?=
 =?utf-8?B?eXhxQzc4RFFFRWhJL3Y0d2JPZUJqNFJFOG5WK01OUUVOZHROQUFHMFU4dC85?=
 =?utf-8?Q?Aauohe/ETWahlquU=3D?=
X-Exchange-RoutingPolicyChecked: ZCLPsTsHqXWQTAbKFjNf02OADGVSUnyjTzCXWybYAOHpljdDnp3qVhOxU0GSNFrpotQ7u8N3mpAfmiY/DAKFRoh+ibIVNCLzzUpJf8o53vhRP8YwgHPZx/y+YSWQd4VOL5Rahjw4E3KGxX4OUCLiNDGNkutG5J8EJKFJ/VVQhYpR9Wbbu8+Ge6bmWbQNWzMiCc+6svkArEj5weZUSVvO0Xa7ziCUuwqF8Tw5pjIPCVIH3s6NUwMz3h/Rk7QRO6ZixtMroSj4qkhBlbeMBZQDMMFlH1yEUVPkn+y4mXlIS4SgygbxOwhY6n28OJGnpp/HOJiuJRWm1G1Gab3hPFfpPA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 24b9a7b6-36e1-47a0-959f-08df5c8cc3f3
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:26:16.5807 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5a2PBTyn8iHTbr8/uJQcCOZBbRcHw675DBIFXb7xwtUtQCRbsIhakzrk8egE6GH7W0H1Q4oRj+4cz35YI9qDAOn/Wx8PCFuEljC6z2kJsSk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR11MB419170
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 1:34 AM, Yuanfu Xie wrote:
> e100_probe() registers the net device and creates nic->cbs_pool with
> dma_pool_create() afterwards.  register_netdev() publishes the device in
> sysfs and releases RTNL before it returns, so the interface can be brought
> up while probe() is still between those two calls.
> 
> e100_open() then runs e100_up() -> e100_alloc_cbs(), which passes the
> still-NULL nic->cbs_pool to dma_pool_zalloc().  dma_pool_alloc() takes
> pool->lock without checking the pointer, so enabling the interface in that
> window dereferences a NULL pointer.
> 
> Found by a static analysis of probe() ordering in network drivers.
> 
> Create the pool before registering the device.  If registration fails,
> destroy the pool instead of unregistering a device that was never
> registered.
> 
> The crash seen when the device is brought up during the window:
> 
>   Oops: general protection fault, probably for non-canonical address
>   0xdffffc0000000005: 0000 [#1] SMP KASAN NOPTI
>   KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
>   RIP: 0010:kasan_byte_accessible+0x15/0x30
>   Call Trace:
>    <TASK>
>    dma_pool_alloc+0x66/0x400
>    e100_alloc_cbs+0xe6/0x260
>    e100_up.part.0+0x17/0x1e0
>    e100_open+0x50/0x90
>    __dev_open+0x231/0x460
>    __dev_change_flags+0x2e9/0x390
>    flags_store+0x11e/0x150
>    </TASK>
> 
> Fixes: 98468efddb10 ("e100: Use pci pool to work around GFP_ATOMIC order 5 memory allocation failure")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>

> ---
> Tested on a Linux 7.3 debug kernel (KASAN and LOCKDEP enabled) with QEMU's
> i82557b NIC: rebinding the device while the register_netdev() return path is
> delayed with kprobe_widen and then writing IFF_UP through the sysfs flags file
> produced "Oops: general protection fault, probably for non-canonical address
> 0xdffffc0000000005" and "KASAN: null-ptr-deref in range
> [0x0000000000000028-0x000000000000002f]" with dma_pool_alloc, e100_alloc_cbs,
> e100_up and e100_open in the call trace, in 3/3 runs.  The report is raised by
> the KASAN check on spin_lock(&pool->lock) at RIP kasan_byte_accessible.
> e100 is built into that kernel, so the patched module could not be loaded to
> rerun the trigger; the changed file builds with W=1 and default flags without
> new warnings and checkpatch --strict is clean.
>   drivers/net/ethernet/intel/e100.c | 12 +++++++-----
>   1 file changed, 7 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
> index 29960762e64a..27232358e65e 100644
> --- a/drivers/net/ethernet/intel/e100.c
> +++ b/drivers/net/ethernet/intel/e100.c
> @@ -2945,10 +2945,6 @@ static int e100_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>   	pci_pme_active(pdev, false);
>   
>   	strcpy(netdev->name, "eth%d");
> -	if ((err = register_netdev(netdev))) {
> -		netif_err(nic, probe, nic->netdev, "Cannot register net device, aborting\n");
> -		goto err_out_free;
> -	}
>   	nic->cbs_pool = dma_pool_create(netdev->name,
>   			   &nic->pdev->dev,
>   			   nic->params.cbs.max * sizeof(struct cb),
> @@ -2957,6 +2953,11 @@ static int e100_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>   	if (!nic->cbs_pool) {
>   		netif_err(nic, probe, nic->netdev, "Cannot create DMA pool, aborting\n");
>   		err = -ENOMEM;
> +		goto err_out_free;
> +	}
> +	err = register_netdev(netdev);
> +	if (err) {
> +		netif_err(nic, probe, nic->netdev, "Cannot register net device, aborting\n");
>   		goto err_out_pool;
>   	}
>   	netif_info(nic, probe, nic->netdev,
> @@ -2967,7 +2968,8 @@ static int e100_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>   	return 0;
>   
>   err_out_pool:
> -	unregister_netdev(netdev);
> +	dma_pool_destroy(nic->cbs_pool);
> +	nic->cbs_pool = NULL;
>   err_out_free:
>   	e100_free(nic);
>   err_out_iounmap:

