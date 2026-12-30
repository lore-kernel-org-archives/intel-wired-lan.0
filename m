Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F295606A686
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 11:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=j5Xk1pjJ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V/1PYNO1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DD01480962;
	Wed, 30 Dec 2026 11:32:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MORUjTDoUHxY; Wed, 30 Dec 2026 11:32:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1FF7B808A0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798630374;
	b=lBM6ps95+QYQ66mpYExAweB2QStAnpLiFOKsFbl0GAJs19e38E5e3DNqBlXipa/P5SCD
	 O5AKNdr/X7fEDXxvfL6Iq6KOu+W/W+0nbKc1DDo49lenM583cmpABq+9LuSbIbAb3xlK/
	 gjEG73wpNjDskiqzc6IgFXI1LLZhOmxic2FYmy4P+sy08EdBG2re/7tZVdKhtVpsb8lNk
	 Asnlh5Mi8HohTXMS2Y59BYXoBmOzbGgff/puWWfyYtQ/Jxff62GW7mz2Qmi5ILQIwzPjN
	 2y+45E4reEAi+fSi9KwYiElhyJBAgH4h1Nv2/xmbPR1ukNbOBO3z9vkwLvpZg81ZcYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798630374;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Content-Type:Message-ID:Date:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=WWyCGqx6QTzVIjb084M5NlP+cYaNaq6hzQtHtv/KDus=;
	b=tSzU1jhi0wtxFuRhDxS3hKTgbkpt5+IVS3d2q2/RNmykgAt+7j3H+RW5VgLNaAxh2dwp
	 4M2sM49YLCAEpDWlUPNU/YnbdB75IxUJT1dCdorTpWAKApi7UZfc44YCXoHxFPUeb97Lo
	 i2MRG2u7Jhr5czqjmebxZRfdS9v2MkUECwvEurw9h8srlMFwU9rrgMBVxYxlBcOmHmLbv
	 +PRpxGzXBsQCrsU1mwrWJNY6DretUvlWJlq9Is7wUM/yjHvKc40Y1O/ZjUva5zWmOvwjV
	 WX9LRKThtfRA8fDU0AbWhs5NHe50AsYqKliU7yprDW658Go729ukyUh1aU3HZKx2Pvg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="V/1PYNO1";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798630374;
	bh=WWyCGqx6QTzVIjb084M5NlP+cYaNaq6hzQtHtv/KDus=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j5Xk1pjJPNPh1p+H3f5eMAkP7eQTVPyOmdBjARDb8XDB1DHchHOX6mlMSavv2rxRU
	 iVhuRgeoiLdldTB2cEKUb3Uy5MEA/BbJEzzFyOxo6GNDmdDSgFOG6Hqix5IgNDmjPK
	 JS5Q+iQax78JNgmiM70GXffsuMFMSLm2K2TqpF/GxoC+7WgQBHxLjUSEME7cbx5QQZ
	 HpfXI/0N8dAcFTQqOTcGXEtNqnadODOnU+mmdo2TugKn0W6y1/tCXGvDxO2PhZa1mH
	 9gYTMm2icWpnmsoERbULN9Sb81udsyZB/52NRW87W0vFGFN6qbrKHwhkOHcRhPWh8l
	 SFAgc2F1VvdMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1FF7B808A0;
	Wed, 30 Dec 2026 11:32:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C731E3F3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 11:32:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B8547808A0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 11:32:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3XQvwqqL5oZ4 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 11:32:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3A26680879
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.18;
 helo=mgamail.intel.com; envelope-from=dima.ruinskiy@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=V/1PYNO1
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3A26680879
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 11:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798630371; x=1830166371;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:mime-version;
 bh=WWyCGqx6QTzVIjb084M5NlP+cYaNaq6hzQtHtv/KDus=;
 b=V/1PYNO15+dUgqG6iQe9SfnkciUMsh7gPxa/en3xb1BUbtmgTDKDaqRg
 T9fQ/WmVbnOiK5pEZTi8iGh8aBDboWmnQssAPCSm69tBVFFe7DcCKsvst
 mZtq8usCxlpsomsdZ6jrOm4VscaEWiV/HuzdjgBEFwjHdJ4Hf0DHu0mDc
 9AgsdoSAwBsaqqpThi8xkfu4/3XtMkIssJzRs+3l/9bIam3RdmqIZqgUr
 4eoQDccZ4QduyVOZnG/lcpmWT3BVfNPT436uDyBhcxBc9gOhN8yzyPWFn
 8Azm3umlikNkB2qHWZG2SmwoXmIa0Kr5z2RLctp6kIFhWbc5GtYzDr0cw Q==;
X-CSE-ConnectionGUID: Gslg0D26TkqYv3k07dgmoQ==
X-CSE-MsgGUID: yzcAK+7NReWarRkGDl0hzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7555643"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208,223";a="7555643"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 03:32:49 -0800
X-CSE-ConnectionGUID: bCSulK4DTQyjUZw0uBLuqA==
X-CSE-MsgGUID: GtXeD263TSa7Ocen1v+WPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208,223";a="20529817"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 03:32:48 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:32:48 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 03:32:48 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.4) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:32:48 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO6PR11MB5617.namprd11.prod.outlook.com (2603:10b6:5:35c::14)
 by SA1PR11MB6661.namprd11.prod.outlook.com (2603:10b6:806:255::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 11:32:36 +0000
Received: from CO6PR11MB5617.namprd11.prod.outlook.com
 ([fe80::a93d:4c42:c821:3cb2]) by CO6PR11MB5617.namprd11.prod.outlook.com
 ([fe80::a93d:4c42:c821:3cb2%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 11:32:36 +0000
Content-Type: multipart/mixed; boundary="------------SAa6gqwCxJN45rb1UkuZSZxP"
Message-ID: <87c3be0c-ef2a-4b0e-a7a1-b14fdae4a5f2@intel.com>
Date: Wed, 30 Dec 2026 13:32:29 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] e1000e: add more Dell Pro systems to disable
 K1 list
To: ChunAn Wu <an.wu@canonical.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>
CC: Chia-Lin Kao <acelan.kao@canonical.com>, Jacob Keller
 <jacob.e.keller@intel.com>, Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261230083323.2324323-1-an.wu@canonical.com>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <20261230083323.2324323-1-an.wu@canonical.com>
X-ClientProxiedBy: TLZP290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::18) To CO6PR11MB5617.namprd11.prod.outlook.com
 (2603:10b6:5:35c::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO6PR11MB5617:EE_|SA1PR11MB6661:EE_
X-MS-Office365-Filtering-Correlation-Id: fc7d5d33-8cbc-4d42-0e76-08df66689a41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|6049299003|1800799024|23010399003|366016|7416014|376014|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|11063799006|56012099006|4053099003;
X-Microsoft-Antispam-Message-Info: E9cjs9vHzSziCg7g6RRmqexmnwNoBvZvrJTbmE0RCn/XesP3e7piLG3pmFLvKRR+WSyxrdldQCorMKOv2dna13/UhQcknyXAGfl205DAoEc2KKdH1OUc1BVyoSrXXsr5/KTRN8OhP0am203lkFuZGyIhbijWv6jtuApmYzGj3z1Nsr9JdnuDInvrFmdVxl9Kshn4JYNfHw7dWDD6xZ1xffUTPHPcI1VHvBWW0LJYBnO/XwJqiAznfSYsm00UwhIH3fNhc8RtXIm102L145XeHTtlx/+ZeR0NrER4Jvph/+YBvSCqqwh8n1a+F3OHWiqt5uRFkSFlZzY95GcFaelL2N6ei7os6V9ZQMdMXloXcxVxlJaMMn25qahI/DUd9SAqx/XN+lv12Ivw8czxvksnkLGYZbeYVS8F/jylfKO7N+bTlXT1P/8AxuG+bLGFTnYt7MihgX1iWT2ZtmTWsG0Ks0FcCa/zZfDFKhSp1Zn7FEkoEfa42MYPC68xLhXmXp2n6uhxOSrn724ORsxMozypBexnrdd8gbwsgxBDhm8BYQmRnWnzR+JBJ1bpefm7p/b1OOWkgNe+IG41e3JMJhl2KWYraSz3PkBvoefAo04IUNoyAMcTB3RjUlnrK1Hs9MpSgwq3qm1KcPK5lrqthk5AriUtmevGlYUR73zTlar2QGU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR11MB5617.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(6049299003)(1800799024)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(11063799006)(56012099006)(4053099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UktmSnA0MHNwc25BWHR2RVNCTkYybUJOZ3lQRmVobDYvSWF2VzlIcUZSNlY0?=
 =?utf-8?B?VjRVOVRUSEl3MWh3WTU1M21RS1lyR0ZWQ3dRUERkV3RLT3hoRS8yY3M1Y2hY?=
 =?utf-8?B?OGpVRENVZmREOTlKZVdqVmQ5WldVaStnNnlhdXZzM0UxMzIzZ293Ulc3Vkhs?=
 =?utf-8?B?REVwTThJQk5LVHd0bUdteDBHZzRFUFZIZFBlMk1sc3ZOQWQwd2x4c0RGZFA3?=
 =?utf-8?B?ZTd1V1JWcnREaWtqaS9Tck1OeHdRR0xPenNTaU9nUHJvdWhqVkdLakprOEQ3?=
 =?utf-8?B?aDUzd0szWDRSQ25uWjBLTkwyMHd0dVdEbFFRVmFkNUdHeUhudnZIVUFJNVBQ?=
 =?utf-8?B?M2ZZSFRqSjExeTdZWWZsazVnTzVsbWE4d2o1MUxtTmxDeGFwZUg3LzJNa0Vz?=
 =?utf-8?B?ZGl3QWwycXBnNW1lRnBuWWZyMHZBM1ErS3VUSHpIM3BuM0tIY1lUUldJVVBr?=
 =?utf-8?B?bEJ2cjhFRU5McGkrSlpocUN3dDZJTzdBVEpEYlhjYmRnSFRpQmNPam1UUTNN?=
 =?utf-8?B?Nk1LcCtadkIrbUc3RnFhNXFKLzh1eXU1elE4UFh4bTFzS0lDT3BON1MwOEI1?=
 =?utf-8?B?YlNML3BlZUNWWlhDZFNxWVV3clVZVWZFTm1ocWlZMHRaTURlTmk0d3NiWCta?=
 =?utf-8?B?SDQ3ZE5RbnVJSy9KKzdaOTI3SktmREF0WWFXSWYvTkh5MWUrSE41R2l5eC95?=
 =?utf-8?B?Z0FLNmo0elpIL2lHaWNyNXM1V0FyTFQ3azM1UW1RRExYQWo5SXlnMXJwcmRH?=
 =?utf-8?B?MlVRYXA4QnJSa0U5WnZKY3ExY2laUFA2MDUxRWxzWnMrYloyZVQ1YnhHM2hs?=
 =?utf-8?B?elZ4UWpaaVhuYUFUSVh1NDdKY3VlRUo4eVArUHR4TEY4SWZ5ZmsrMDZGRVNG?=
 =?utf-8?B?dGtUTFJYMDVrS0ZaUFhkZUdZcHF2WHdobFMwTXdEcUQ4RCs4Nzh1NVhMNk5v?=
 =?utf-8?B?WGk5NEtrQlloNjFHY1pNcEV2WjErM3ExQlFtVlRPODhJZlgvUHY2dmdnaVBM?=
 =?utf-8?B?WUVJRHNYSkVBY2phMVp1bWhUak5qWSt2VVBYdm9MSFhhV1pmM21sVi91Q0tm?=
 =?utf-8?B?QVlZV2lrRndtOVVQT1BwQjUvR24zK0pNYmxBQTh6WURBUS92L2dDRjNEaUlR?=
 =?utf-8?B?S2RUR2hsc1FxcmpIS3pObmpEZjlacWlyTVNyTFdxWTVuRUxPV0paTEs1b1Mw?=
 =?utf-8?B?VDArTjc4WUZoc2IxSDhXWE1uT090UWxaelY4YUozTHA1OGdtdG1aVFJYQm9D?=
 =?utf-8?B?SnM4WU1lUGcyV05UbFB6M1J2WWIvV3RldFIwanNTb1QwclNJZGQwQmZKaU92?=
 =?utf-8?B?b1NsWTJQeUtSUlBWTUFzUUNMbEhvQ1kvWjF3ZFVzSURCOFd2L1p2S2tFbUJ1?=
 =?utf-8?B?S3Y2WWI0ZDVuSHlrQlovZ0t4cjU5OVIvV0JSLzlRNWZEZkxIcVZ3MXFSN1lq?=
 =?utf-8?B?bDhJMGU5dFc2TkFRcHpCYkZTWCtESmZGUzN6cndEcUFTUllzSHpiMmkzczBR?=
 =?utf-8?B?djkzSDRVVDRHRTVhbmJpa08vMlVIL3NBQ3hMbHZHTTQxWTZsY2pMKzhtUStM?=
 =?utf-8?B?S3BITFo1blBrZk52TjVtMTF4aVkyeXVDWnVTUGlhem1McUJzSC9JbEdOOStL?=
 =?utf-8?B?RlRMNFgxck9nZUloTWE0ZVMzWGtCUEtkR3NkWmtzUm5uWDJyVDdpcGRYZFdX?=
 =?utf-8?B?RkkyZjBieTZ0ckhzRmx6YjFwc0dvb3ZPcnpYeUptbit1YmUyNll3RnNFZDM1?=
 =?utf-8?B?eGlNNWFoZU5HNkc5WitkVHlETTVQa3VjclNuUW9Od1NmWkZMQzdoUlF0L09s?=
 =?utf-8?B?SzRac3p0alErUjc0M25zcFYwNVlNekM0bGVkTXZxYmJ1WW94Uncva214LzB5?=
 =?utf-8?B?Tmg3ZjBGbmVYV2ZiK2YzZkJ6bE02VTgzMUU2azhlcEFUNWNQSVJvdjlXcVgx?=
 =?utf-8?B?Rm9nQ3l4SEtQSThuZlFZclU1bThuOWpxWXpoOFNTOHVwaGxtSUpodC9IaHFa?=
 =?utf-8?B?Z1NSRk5BZ2xlNzdPNXEwYkRuZ3NBNytRTWpKREQxSzRlRzFmZ1VTQ01HTk5N?=
 =?utf-8?B?LzYzUnEyT3ZFbEpBS29NN0k4YXFuQm5LM2Y4cWE0NUxjQ0RXR3BLRXZVNW9V?=
 =?utf-8?B?b1BIVUs0U2NNQUIyeU04VU9WeCtVRVYwRC9YN05yQnhqbHloUUZmVFkxaDRW?=
 =?utf-8?B?ai9hZVdhQmxpVnU3Ti8vOFowTGl0dm1lS25Fc0pUS3ZFZUlaVis0dzd0cmtt?=
 =?utf-8?B?Mk9sZzFiTnA0RFVLaERzSFpyRUhoZlBuY1V0Y0hJY0tMNTVoQjRnVm5LOVdu?=
 =?utf-8?B?TUpFSmZWM1gxTU55cUxSWndMODFDMGovN2l0cWFaOEEwVGZkZjFSUT09?=
X-Exchange-RoutingPolicyChecked: FDSo6wnwoFhm+DPeK3ihNRrY0eEDbP+Ee/s2Ue36j9RXHpT7SVqnHmMijQHa4p3wvwCU5SqzImwFevT2YEj1XBey+IdvvMdIqJ1JHuyOLTC/LkWLGxtn+HGSNVT9iS1CdsCfwidQObJ/pOMRmLsxt0SMY6BfZtGZfw95nmMf/5lE2+OwSNHGosYSbL3crvl0dzBjdpNOaYBKs//TEBl9qQQpDh6zo0R/AgxkawCUiqj1UsfDstGYuAhclZc8KxhfiSku9gE1AcVyw8Kit9ssO03+W3NPYo8/I+mk+YV1apeGa4ba8RVHWl1i4P9TXilLmWJTqN73njjz9eFg4Dql/w==
X-MS-Exchange-CrossTenant-Network-Message-Id: fc7d5d33-8cbc-4d42-0e76-08df66689a41
X-MS-Exchange-CrossTenant-AuthSource: CO6PR11MB5617.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 11:32:36.2251 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DQJc8PxUK2kBylnAUtZp3u0ogsNX8Ym3PDpwMPY6YlYKHQK0rn5aYbPcSjOnmKUfPuFRed3ETvp53+sRwc82ew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6661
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------SAa6gqwCxJN45rb1UkuZSZxP
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/12/2026 10:33, ChunAn Wu wrote:
> Since commit 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout
> and re-enable K1 on Meteor Lake"), the following Dell systems with an
> I219-LM do not enter SLP_S0 during s2idle:
> 
>    Dell Pro 5 Tower P5T1270
>    Dell Pro 5 Slim P5S1270
>    Dell Pro 5 Micro P5M1270
>    Dell Pro 7 AIO 27 P727270
>    Dell Pro 5 AIO 24 P524270
>    Dell Pro 5 AIO 27 P527271
>    Dell Pro 5 14 P514270
>    Dell Pro 7 14 2-in-1 P704270
>    Dell Pro Precision 5 14S PW514270
>    Dell Pro 5 16 P516270
>    Dell Pro Precision 5 16S PW516270
>    Dell Pro Precision 5 14 PW514271
>    Dell Pro Precision 5 16 PW516271
> 
> The CPU cannot reach the deepest platform sleep state and the PMC
> hardware sleep counters do not increase. Disabling K1 on these systems
> restores SLP_S0:
> 
>    # ethtool --set-priv-flags <iface> disable-k1 on
> 
> Add the systems to disable_k1_list so that K1 is disabled by default.
> 
> This is a workaround until a proper fix for the underlying problem,
> which appears to be a handshake issue between the driver and CSME on
> I219-LM [1], is available.

Hello An,
I prefer not to add to the list systems affected by the SLP_S0 issue, 
only to remove them later, since we already have a potential driver-only 
proper fix. I'm reattaching the patches I sent in an earlier email. They 
are meant to be tested one at a time, not compounded.

Could you check if either one of them can resolve the SLP_S0 issue on 
your machines?

--Dima
--------------SAa6gqwCxJN45rb1UkuZSZxP
Content-Type: text/plain; charset=UTF-8; name="e1000e-s0ix-k1off-mpg.patch"
Content-Disposition: attachment; filename="e1000e-s0ix-k1off-mpg.patch"
Content-Transfer-Encoding: base64

RnJvbSA5YjU0MmQ5ZDYxYTg1YTMzOTJmZDFmOWYxY2I3NzEyZDFiMzkxMGM2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBEaW1hIFJ1aW5za2l5IDxkaW1hLnJ1aW5za2l5QGludGVsLmNv
bT4KRGF0ZTogVGh1LCAyNCBEZWMgMjAyNiAxNDo1NDowNyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
aXdsLW5ldF0gZTEwMDBlOiBGaXggU0xQX1MwIG9uIHNvbWUgTUUtZW5hYmxlZCBQYW50aGVyIExh
a2UgLwogTm92YSBMYWtlIHBsYXRmb3JtcwoKT24gc29tZSBNRS1lbmFibGVkIFBhbnRoZXIgTGFr
ZSAvIE5vdmEgTGFrZSBwbGF0Zm9ybXMsIHRoZSBDUFUgY291bGQgbm90CmVudGVyIFNMUF9TMCBk
dXJpbmcgc3VzcGVuZCwgYmVjYXVzZSBHYkUgd2FzIG5vdCBwb3dlci1nYXRlZC4gVGhpcyB3YXMK
cm9vdCBjYXVzZWQgdG8gdGhlIGUxMDAwZSBkcml2ZXIgZW5hYmxpbmcgcG93ZXIgZ2F0aW5nIGZl
YXR1cmVzIHdpdGhvdXQKaGFuZHNoYWtlIHdpdGggTUUuIE1vdmUgTVBHIG9uIGFueSBsaW5rIGFu
ZCBLMS1vZmYgdG8gbm9uLU1FIGZsb3cgb25seS4KClNpZ25lZC1vZmYtYnk6IERpbWEgUnVpbnNr
aXkgPGRpbWEucnVpbnNraXlAaW50ZWwuY29tPgotLS0KIGRyaXZlcnMvbmV0L2V0aGVybmV0L2lu
dGVsL2UxMDAwZS9uZXRkZXYuYyB8IDIwICsrKysrKysrKystLS0tLS0tLS0tCiAxIGZpbGUgY2hh
bmdlZCwgMTAgaW5zZXJ0aW9ucygrKSwgMTAgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJp
dmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvZTEwMDBlL25ldGRldi5jIGIvZHJpdmVycy9uZXQvZXRo
ZXJuZXQvaW50ZWwvZTEwMDBlL25ldGRldi5jCmluZGV4IDdhZjkzMWQ0MzBjYy4uNzkzNjdiOTM0
NWY3IDEwMDY0NAotLS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9lMTAwMGUvbmV0ZGV2
LmMKKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvZTEwMDBlL25ldGRldi5jCkBAIC02
NDUzLDYgKzY0NTMsMTYgQEAgc3RhdGljIHZvaWQgZTEwMDBlX3MwaXhfZW50cnlfZmxvdyhzdHJ1
Y3QgZTEwMDBfYWRhcHRlciAqYWRhcHRlcikKIAkJbWFjX2RhdGEgPSBlcjMyKENUUkxfRVhUKTsK
IAkJbWFjX2RhdGEgfD0gRTEwMDBfQ1RSTF9FWFRfRE1BX0RZTl9DTEtfRU47CiAJCWV3MzIoQ1RS
TF9FWFQsIG1hY19kYXRhKTsKKworCQkvKiBFbmFibGUgSzEgb2ZmIHRvIGVuYWJsZSBtUEhZIFBv
d2VyIEdhdGluZyAqLworCQltYWNfZGF0YSA9IGVyMzIoRkVYVE5WTTYpOworCQltYWNfZGF0YSB8
PSBCSVQoMzEpOworCQlldzMyKEZFWFROVk02LCBtYWNfZGF0YSk7CisKKwkJLyogRW5hYmxlIG1Q
SFkgcG93ZXIgZ2F0aW5nIGZvciBhbnkgbGluayBhbmQgc3BlZWQgKi8KKwkJbWFjX2RhdGEgPSBl
cjMyKEZFWFROVk04KTsKKwkJbWFjX2RhdGEgfD0gQklUKDkpOworCQlldzMyKEZFWFROVk04LCBt
YWNfZGF0YSk7CiAJfQogCiAJLyogRW5hYmxlIHRoZSBEeW5hbWljIFBvd2VyIEdhdGluZyBpbiB0
aGUgTUFDICovCkBAIC02NDcwLDE2ICs2NDgwLDYgQEAgc3RhdGljIHZvaWQgZTEwMDBlX3MwaXhf
ZW50cnlfZmxvdyhzdHJ1Y3QgZTEwMDBfYWRhcHRlciAqYWRhcHRlcikKIAltYWNfZGF0YSAmPSB+
QklUKDI4KTsKIAlldzMyKEZFWFROVk05LCBtYWNfZGF0YSk7CiAKLQkvKiBFbmFibGUgSzEgb2Zm
IHRvIGVuYWJsZSBtUEhZIFBvd2VyIEdhdGluZyAqLwotCW1hY19kYXRhID0gZXIzMihGRVhUTlZN
Nik7Ci0JbWFjX2RhdGEgfD0gQklUKDMxKTsKLQlldzMyKEZFWFROVk02LCBtYWNfZGF0YSk7Ci0K
LQkvKiBFbmFibGUgbVBIWSBwb3dlciBnYXRpbmcgZm9yIGFueSBsaW5rIGFuZCBzcGVlZCAqLwot
CW1hY19kYXRhID0gZXIzMihGRVhUTlZNOCk7Ci0JbWFjX2RhdGEgfD0gQklUKDkpOwotCWV3MzIo
RkVYVE5WTTgsIG1hY19kYXRhKTsKLQogCS8qIE5vIE1BQyBEUEcgZ2F0aW5nIFNMUF9TMCBpbiBt
b2Rlcm4gc3RhbmRieQogCSAqIFN3aXRjaCB0aGUgbG9naWMgb2YgdGhlIGxhbnBoeXBjIHRvIHVz
ZSBQTUMgY291bnRlcgogCSAqLwotLSAKMi40NC4wCgo=

--------------SAa6gqwCxJN45rb1UkuZSZxP
Content-Type: text/plain; charset=UTF-8; name="e1000e-s0ix-mpg.patch"
Content-Disposition: attachment; filename="e1000e-s0ix-mpg.patch"
Content-Transfer-Encoding: base64

RnJvbSBiNGEwNWVhYjVkNDI0ZmZjZDJmZTg2NjMyNDkyZWY5MGM5ZjUxZDA2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBEaW1hIFJ1aW5za2l5IDxkaW1hLnJ1aW5za2l5QGludGVsLmNv
bT4KRGF0ZTogVGh1LCAyNCBEZWMgMjAyNiAxNDo1NDoxOCArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
aXdsLW5ldF0gZTEwMDBlOiBGaXggU0xQX1MwIG9uIHNvbWUgTUUtZW5hYmxlZCBQYW50aGVyIExh
a2UgLwogTm92YSBMYWtlIHBsYXRmb3JtcwoKT24gc29tZSBNRS1lbmFibGVkIFBhbnRoZXIgTGFr
ZSAvIE5vdmEgTGFrZSBwbGF0Zm9ybXMsIHRoZSBDUFUgY291bGQgbm90CmVudGVyIFNMUF9TMCBk
dXJpbmcgc3VzcGVuZCwgYmVjYXVzZSBHYkUgd2FzIG5vdCBwb3dlci1nYXRlZC4gVGhpcyB3YXMK
cm9vdCBjYXVzZWQgdG8gdGhlIGUxMDAwZSBkcml2ZXIgZW5hYmxpbmcgcG93ZXIgZ2F0aW5nIGZl
YXR1cmVzIHdpdGhvdXQKaGFuZHNoYWtlIHdpdGggTUUuIE1vdmUgTVBHIG9uIGFueSBsaW5rIHRv
IG5vbi1NRSBmbG93IG9ubHkuCgpTaWduZWQtb2ZmLWJ5OiBEaW1hIFJ1aW5za2l5IDxkaW1hLnJ1
aW5za2l5QGludGVsLmNvbT4KLS0tCiBkcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9lMTAwMGUv
bmV0ZGV2LmMgfCAxMCArKysrKy0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCsp
LCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVs
L2UxMDAwZS9uZXRkZXYuYyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2UxMDAwZS9uZXRk
ZXYuYwppbmRleCA3YWY5MzFkNDMwY2MuLmM4NGNkODUzNGQ2YSAxMDA2NDQKLS0tIGEvZHJpdmVy
cy9uZXQvZXRoZXJuZXQvaW50ZWwvZTEwMDBlL25ldGRldi5jCisrKyBiL2RyaXZlcnMvbmV0L2V0
aGVybmV0L2ludGVsL2UxMDAwZS9uZXRkZXYuYwpAQCAtNjQ1Myw2ICs2NDUzLDExIEBAIHN0YXRp
YyB2b2lkIGUxMDAwZV9zMGl4X2VudHJ5X2Zsb3coc3RydWN0IGUxMDAwX2FkYXB0ZXIgKmFkYXB0
ZXIpCiAJCW1hY19kYXRhID0gZXIzMihDVFJMX0VYVCk7CiAJCW1hY19kYXRhIHw9IEUxMDAwX0NU
UkxfRVhUX0RNQV9EWU5fQ0xLX0VOOwogCQlldzMyKENUUkxfRVhULCBtYWNfZGF0YSk7CisKKwkJ
LyogRW5hYmxlIG1QSFkgcG93ZXIgZ2F0aW5nIGZvciBhbnkgbGluayBhbmQgc3BlZWQgKi8KKwkJ
bWFjX2RhdGEgPSBlcjMyKEZFWFROVk04KTsKKwkJbWFjX2RhdGEgfD0gQklUKDkpOworCQlldzMy
KEZFWFROVk04LCBtYWNfZGF0YSk7CiAJfQogCiAJLyogRW5hYmxlIHRoZSBEeW5hbWljIFBvd2Vy
IEdhdGluZyBpbiB0aGUgTUFDICovCkBAIC02NDc1LDExICs2NDgwLDYgQEAgc3RhdGljIHZvaWQg
ZTEwMDBlX3MwaXhfZW50cnlfZmxvdyhzdHJ1Y3QgZTEwMDBfYWRhcHRlciAqYWRhcHRlcikKIAlt
YWNfZGF0YSB8PSBCSVQoMzEpOwogCWV3MzIoRkVYVE5WTTYsIG1hY19kYXRhKTsKIAotCS8qIEVu
YWJsZSBtUEhZIHBvd2VyIGdhdGluZyBmb3IgYW55IGxpbmsgYW5kIHNwZWVkICovCi0JbWFjX2Rh
dGEgPSBlcjMyKEZFWFROVk04KTsKLQltYWNfZGF0YSB8PSBCSVQoOSk7Ci0JZXczMihGRVhUTlZN
OCwgbWFjX2RhdGEpOwotCiAJLyogTm8gTUFDIERQRyBnYXRpbmcgU0xQX1MwIGluIG1vZGVybiBz
dGFuZGJ5CiAJICogU3dpdGNoIHRoZSBsb2dpYyBvZiB0aGUgbGFucGh5cGMgdG8gdXNlIFBNQyBj
b3VudGVyCiAJICovCi0tIAoyLjQ0LjAKCg==

--------------SAa6gqwCxJN45rb1UkuZSZxP--
