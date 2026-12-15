Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663E6606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 21:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=AOFNghSV;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P6gRT0Ge
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F98381F3B;
	Tue, 15 Dec 2026 21:39:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DfgbQ9nnF-dQ; Tue, 15 Dec 2026 21:39:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8EFCC81F9E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797370751;
	b=NNXP37FcqML1tkUrXokaBoWrA7NizejJeJxB1ehSACsGiiqJu7NhB2U+JGXK9HhqfJj7
	 kssamzpLoewbr+JiMYX+pYf7F3KH4nYc/CzgC+CGAfUEONH1NpxW64UVPFHZ52ltRNJWt
	 0/Na2vGqtjvuHJaJP9fSkD7gxj5ul4oZ5nfn4ovqWWTx743uUKRzg+VEzmUMheUiRjNaz
	 ZkENRFa32p36ya8/wIkwtmbXjzClYhnaUR1+KXTJ53q25L/QmAXn9jvrrKeA41bpTVCA7
	 gdq/UDNZ1HS4UyhR9Wp2f43HS4d9dgoVyZ/UKqekD8yAAKDpffEgs1avSnzLseC98WQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797370751;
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
	bh=a3tcbNBJNjyv6JeHoh2ZhnD+VFG6osB3FOxQuYe4hJc=;
	b=DPffKn+kz45D2BMyIYwH2FFpyJ7jZnUA1F1UluQbZZdYU26rpIefMu5qm/8v2SCyuzuq
	 a0hRiicz092ldYzZW7J9VjEu+q1K51kaxzI6z7c5BKu+6WhjSvZvPCmoXP3yUAv5L/gbr
	 ykf/StVt4WyXgtlaAbamtQUF6EqjkPd7YXFxNkBVwWdXQlL8Ohj8HaMN1ANbLh84p7U02
	 redcdUSohsxAIiubl//Q1IqwD+ql23CYfdFzq+0++orv3SmfqhTR78Xs48gALBdMtnxTy
	 oxx/O9rEHuFShTAc8JbY+yxNII/ziO99zOqjXgSY372cwuCeQywyW7AGhEeRZLx3eZg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P6gRT0Ge;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797370751;
	bh=a3tcbNBJNjyv6JeHoh2ZhnD+VFG6osB3FOxQuYe4hJc=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AOFNghSVdDLI6DWSS0uqXuP0SEfj9d9zpoy4T8KE9GGPb+RkOJaDQBu6Vpqm5tBhj
	 TVQMXRC1x2+Sggeh+ape3p1dNGWgkpTLG2ntNPbM5MEtTlkne050/XL6vZbY9lQa/V
	 qudxSd8f7JSNqK0OcCm13qMO1Ttr/nGT3B++mBloeih7EtC29W43tkhpYz4747zAgx
	 vfkYCxL/vDld1Dp38W+ZeKpBtmpvoUqd/mOklxZIcK3CZqYDbDd6IiNDGj8CUUyH+q
	 U3XKTreaBcXIz1eUrUVQS2JB0RRkWv+N9tcPdZGA2KSnvfreBe4sv+Jge67UMcGljy
	 iCCXCIgNoeX9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8EFCC81F9E;
	Tue, 15 Dec 2026 21:39:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2552F977
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 21:39:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 15D6381F3B
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 21:39:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zEswRZMvjRQh for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 21:39:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E329681F9E
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.9
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.9;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=P6gRT0Ge
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E329681F9E
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 21:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797370749; x=1828906749;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=a3tcbNBJNjyv6JeHoh2ZhnD+VFG6osB3FOxQuYe4hJc=;
 b=P6gRT0Ge/luV+O7dHMWln4zdDw1+qQN8s0568vCgRFK0vV0/axGtVGXH
 FnGyV9hvbcVvysh+kfxdcKyehmc4zJf9Ps45ZK5qRPah5RASBijzqXKMg
 3tOc+QAad1xiqXs/4diHsfl/gkOQ5N1rwQWLhN/7Zt4TRV5FCJdDN3B90
 +R0UgIgH2LmLP7egHUrg4IBtcrRRdOlEptmQtFDFb0p50nLyujnpPTgT+
 Bm1/BGgAvdHkbWJ05l14QjyKM+t1pu1dgjUaJGVWwHa6CvTBpiPsC27Pq
 ra2bszNMcBjQ2wMKzDmoungXfiyij5a0yVYz04ogzpDEcaj185aQxFFPc w==;
X-CSE-ConnectionGUID: Lv5mDXXqTzqNOord6MgT3g==
X-CSE-MsgGUID: B0rm7XebTF6Gg/A1MaQ8hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6389692"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6389692"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:39:07 -0800
X-CSE-ConnectionGUID: Yi1DXw7lR+WFU3YIWDMw0g==
X-CSE-MsgGUID: m/AEi54AST+odD1i4ptdJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17192712"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:39:07 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:39:06 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 13:39:06 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.59) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:39:05 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by SA0PR11MB4751.namprd11.prod.outlook.com (2603:10b6:806:73::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:38:57 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 21:38:56 +0000
Message-ID: <2f5ef9fd-766c-47a5-a3d8-3004763e9366@intel.com>
Date: Tue, 15 Dec 2026 13:38:52 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v5 2/5] ice: add PF to PTP port list only after
 initializing
To: <sashiko-reviews@lists.linux.dev>, Intel Wired LAN
 <intel-wired-lan@lists.osuosl.org>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-2-04afed17f504@intel.com>
 <sashiko-outbox-269716@kernel.org>
Content-Language: en-US
From: Jacob Keller <jacob.e.keller@intel.com>
In-Reply-To: <sashiko-outbox-269716@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4P223CA0001.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:303:80::6) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|SA0PR11MB4751:EE_
X-MS-Office365-Filtering-Correlation-Id: dd5921c2-8737-48ae-6cfa-08df5af3d1f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261021123027099003|261026140227099003|261028144727099003|261009223027099003|261022105027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: G2AKF34hlvBNmQlO7dRt8MOGBmwew7bS6fEmfAkt5xBsHB8NLfI5m4HU7MjcYy6w7tOMSB5fOvVFL2y/8q+O575Zj/CYosmbY6VN/S5efZ4LqlPn3PkXZEbEapAP6/CF4sKnL1OlkfDGS2R9WThpMuyzeCe7eq889EI5yN3llImgzxoxw61yWcbnf3igycprhFaiEy6lineFex+vwnQ0zGUWbWdgcWyyR8Q625nfr3qsUbG9Z0HNmewOFLJaJzim5Z/BtpPJo4rary0KjwVYYrq9NI3STVis7azAiiINl9JMLtKoho4IOiXde3WpAMbQ4EfNI5gEqTprxUnQauSEMe9u6nn9Ak7k0te6I3GQtUyiHI8XHFTiie2T6CxvRw/PbNm29o3WfpT3kZM9+4rJ6UjdVIEnkA0xhFGkkIyEt9CtnazucOAmHs6Oo85B2y8ymXILQ9ThGAcHylWm1RflkZOthjIz9Oyc3oxJrkFmlka88eOV+/PSsbdSUr89892j0qwrx+gyBnNm+sN7lJOVcb8t5wxBGCN4QesCZ+aJOWxJVans0LH03yuNzHB1pdqbU+NX9Lvu+3QCbIZNAPBakP7w2IStpiAjF3tSMGh7/+VxfzmdcBMSljfQe4oThOrworc2gTGBpJxM5EF9802EmQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR11MB8451.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021123027099003)(261026140227099003)(261028144727099003)(261009223027099003)(261022105027099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dGN1NGlwOS85bnB4LzY0bEFCcTBHR01JMXgrWDd3enorMDRtZjEraGEyaFRG?=
 =?utf-8?B?RTYrQ20zNUlrczRONXlUKy9yTGlGMTQ2eEVPRjRQZmZWdkhWQ3JwY0EzRG1M?=
 =?utf-8?B?S0Ezb0tWTmdRN2ppZGhYQ3F1L29GTTZlWXI3SDVDOFZMalU1ZVUyV09MOSt6?=
 =?utf-8?B?U3d3UTV1RlY5OXUwMFRVSmNDVzEzcjR5RzJ4MUl3RjlaM1VVdXVMM2M5a0Ry?=
 =?utf-8?B?dkI0WlN0c3AxSy9tOFoyUHRhb2IrWGVkT3B3R0NEeEpTU1FNTmV0b2pVRWc0?=
 =?utf-8?B?Z0tMSlg3NGhTbWU2S2M5ZFhKZENIeG5qaktBcC9mTmtPTDJyVmJKWFM5VTk2?=
 =?utf-8?B?eHdHZDB5TWpmempCRDVPL014YVdKRk5NQks0T0RycHc5NzREVW9uOWpLdGtO?=
 =?utf-8?B?YnpxVU9ld0kxY3pRN3JzbDF6MXFyU3lIdzJWaG9zUzBNWWwzK3Y4dGdZampi?=
 =?utf-8?B?YWlweDNYdlhRMVgrR2lieXFidlZJZUVKaitUZDF0bGx1OTAzRWlaUTgyYnBy?=
 =?utf-8?B?U0hxNk9LYXF4cm12UG9SL2tLaE1VQ09paEVmSTJEc2lwN2tPUGozM3dmRHcw?=
 =?utf-8?B?eWlGVjNRNmVRV0VqU21Jc1djQlRzalI3N09iTnVKS052QkEyTzhVZkFZcHBC?=
 =?utf-8?B?cmgxc0RlRE52eTBMSVdLZDUrOGdwZDh4MWVrVWtyK3pMTG45MVFjMGdHQUd6?=
 =?utf-8?B?OU5WeUJxU3E2MlFPc1NLMTc0WU8xNkMzVVFIMGQzSFdmN0EzMFJZbGRYTW9p?=
 =?utf-8?B?U252b1M2OG5WczBJWjhtK1I1a2dBRUxFWkY5cWhjS2hvYkJmdHJJUWI4UlFJ?=
 =?utf-8?B?R1BhWEkxTE1UbGs1a3FSaXdwNC9JQ2tKeFhUQW82bG8zb1dWV1lSTkx6eWpI?=
 =?utf-8?B?clBGR1EyTi9NdXFMV3RSU01wK0x1UkVMWVVyYnBEY0JJYkJRYWM4czU4SEN0?=
 =?utf-8?B?bXlnYW9PUis2ZDdRbGhEbVp4d2t2Y2x1Nm1UcEp6ZVpoV0RJYzZSN0JRU1BJ?=
 =?utf-8?B?aHJIUXk1Y2MwaUp3V0JZSWhzcUNtRWFUQ0JFYU45UkxiZnRqVGw2SVN4Z2xz?=
 =?utf-8?B?dTQydDZTQ2EyVnFhcTUzSXpJNHBWaDdqZ05oOHc4enZNVHhiZFRIeW1sM1Yz?=
 =?utf-8?B?ZS9sdlRuRG05SXI5eE54bEFwbFBCMHF5ZHJMVmxkM1ZmUjBUU3ZRMUJXaEJO?=
 =?utf-8?B?OHpzSU94NU5KWk5tcUkzQ3pPMXlOOFJlbndkMEM5a0xZREtzQnREZitmeDcv?=
 =?utf-8?B?Y3hXdXJ6WFZxakNQcStJZ3htUmI3RFIwSHBNUGhNbUdjTTUxL1EwcGtQOUdU?=
 =?utf-8?B?enJ6Ui9jaWowakZ5OUZkNU1QTUtkMTBiTDBKcFFhM2gzZ3RVZU1zdk1hNVF4?=
 =?utf-8?B?MWIraEpKYzFZamJZNkkyN1BNNEFiWnFsb1hNSXpndG9MeXlLZDZDWVpwcFFU?=
 =?utf-8?B?ZHFEeGN3c3BnTkJXdExURGtOYktjcmk3V2k4UUFBRkxuWmlORlQzS3lYMmtS?=
 =?utf-8?B?Y2M3WlNEcVNsNERDRjBHL01nOXpZRnVuSlZQMDg3M0xCNXdYV1BJZ2MxbGww?=
 =?utf-8?B?MkJGaS9naHV6NDdSNmRaU3VFKzRwU0tSWXl2Z1c3ZnJJUWRRWkJhSXFlYkhp?=
 =?utf-8?B?azZpdGpVRkVUd29WOFRKempsaXlKSnB4bGYvNTVKWWYwTy83NVB0cmM3STlS?=
 =?utf-8?B?RFUvUTNJTE1GL0xLcjBHTWlkUFVhQTloSjRqMXdhU1BzUDdHYW4xbjBseEIw?=
 =?utf-8?B?dlFReFZQZkF4VDlRajJGR3hpdlJkSkpHMG5TcEJmRG1EY3hnalZnTCtyVXpk?=
 =?utf-8?B?NXdFYWtEYjZIdWQxTW1BWjRqYlg2dWVsb1JNZisvYnc3VVdGem5SQU5PUnBG?=
 =?utf-8?B?ak1RQXB5KzQrNkdrTHAzTW03a2xyV1o5RkVmTzZqMFYrREJEeEdQbSszQ3M5?=
 =?utf-8?B?TStPUnVhTkxDeWNTV2RGMjc2Qm1kQm9BUFhhaHRCVlg5QkxtNnowNWRaNllS?=
 =?utf-8?B?U3M4Wm9Fd1YwLzVMajNENWtDTDE3ODlONWVHUCtYSVlYQXBVdjVpZmdNeGho?=
 =?utf-8?B?clBrZEtybXZFSUlZdWlRd0VTZEhDOUN1TW1MeWVIcUovbGg1QWdKaDI4dDMz?=
 =?utf-8?B?SEpzUUowMTNOUjJRcXZwTUtQcUw1ek1yNW1KSzl2QzlaUVlicjNjUnJmckNO?=
 =?utf-8?B?SFZtWHA3VXZFU1pxUlVkR2RkRUlVMWIwSVpKQnJjTTVTVjhmSFhRTzEvTTRB?=
 =?utf-8?B?cFJPdXFGNE9rMEdBeTJMYW5FM2Nnb25XZzNxRW5ZSFVuOWR2dnNDTmdSTzQ0?=
 =?utf-8?B?alVlOWFSNElLZmtFOW0vZ3NhSzJ2STM5VmRuaHJqZjVDLzFmQ1FUTCtmSHJi?=
 =?utf-8?Q?ItlioXcnhmRt/dE4=3D?=
X-Exchange-RoutingPolicyChecked: jgyY59owjxgewe4FAy7Ekh81QdUr+11DlorqVl7oyA/0p65p3+W+IcyJYabarKQfo/zwmR4XGrdVDVKV3UwHYpu1sswktuzstZYku/YCXyVnScOoE9CMX8zO9XimqkcdQjXYEfAmXOG6JFrB6RQfvc69t9sI3uSda3n+dAAM+LJKugXWp0OhU5PTKkIxJXHXIMeX2D2w5MXu78U4WEcM9Y21xV0NSHJP+AUtNScl7vctg5PmBx8rt/5t2FAZfVRcr5OUINVjJbp6urvECcnbXycnOYohMf1PXORXjUYI9WAuRJU2GcPapiSq+n+XukgvYqH/9B/348np7QiFZiuK/g==
X-MS-Exchange-CrossTenant-Network-Message-Id: dd5921c2-8737-48ae-6cfa-08df5af3d1f8
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:38:56.1355 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1PivYv60hpkjuScoKKyMAyFXnv2kBkHrMtuB7IDIg+x5OWBZ1bA+3Z43yJZXuNlQvd7Jfr4SpJWlt8ieKRFf+KGL6jaW/izaEuTbw1N7Ao0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4751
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
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/2026 4:37 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ice: ice_ptp_init() frees kworker before
>   ptp_clock_unregister()
> --
> 
> commit 3165b2f94e31b43920f67f00beff739474edee0b
> Author: Jacob Keller <jacob.e.keller@intel.com>
> 
> ice: add PF to PTP port list only after initializing
> 
> This commit reorders ice_ptp_init() so that the PTP kworker and port
> timestamp tracker are initialized before ice_ptp_setup_pf() adds the PF
> to the shared PTP port list, and delays queuing the periodic work until
> the state is ICE_PTP_READY.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> index 4ac30bb92a075..58872e25c2340 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
> [ ... ]
>> @@ -3551,16 +3556,19 @@ void ice_ptp_init(struct ice_pf *pf)
>>  
>>  	ptp->state = ICE_PTP_READY;
>>  
>> -	err = ice_ptp_init_work(pf, ptp);
>> -	if (err)
>> -		goto err_exit;
>> +	/* Start periodic work now that the state is READY */
>> +	kthread_queue_delayed_work(ptp->kworker, &ptp->work, 0);
>>  
>>  	dev_info(ice_pf_to_dev(pf), "PTP init successful\n");
>>  	return;
>>  
>> -err_clean_pf:
>> +err_release_tx_tracker:
>> +	ice_ptp_release_tx_tracker(pf, &ptp->port.tx);
>> +err_release_kworker:
>> +	kthread_cancel_delayed_work_sync(&ptp->work);
>> +	kthread_destroy_worker(ptp->kworker);
>> +	ptp->kworker = NULL;
>>  	mutex_destroy(&ptp->port.ps_lock);
>> -	ice_ptp_cleanup_pf(pf);
>>  err_exit:
>>  	/* If we registered a PTP clock, release it */
>>  	if (pf->ptp.clock) {
> 
> [Severity: Medium]
> Can err_release_kworker destroy ptp->kworker while a concurrent /dev/ptpN
> callback is still using it?
> 
> On the clock-owner PF, ice_ptp_init_owner() publishes /dev/ptpN before
> ice_ptp_init_work() and ice_ptp_init_port() run.  If ice_ptp_init_port()
> fails, err_release_kworker cancels ptp->work, destroys ptp->kworker, and
> clears it to NULL before err_exit calls ptp_clock_unregister() to drain
> active callbacks:
> 

We really should delay ptp_clock_register until everything is
initialized. I'll see how hard that is to fixup.
