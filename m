Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F5C606A682
	for <intel-wired-lan@archiver.kernel.org>; Fri, 25 Dec 2026 07:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=KJsd+7fd;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rpkceRx5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89A9C605C7;
	Fri, 25 Dec 2026 07:08:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TSnqChy091SC; Fri, 25 Dec 2026 07:08:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DA90A60649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798182519;
	b=tIgsGfaqka1tL84Auwafqi5EqnpXXnCz/KK+LoWyLebmahfsY1I/cP+TVrLmKKNEkoke
	 lu2uu69H/k0ELJqer4N7sA3KhJZMG/HR3uYIQyldCtX3Zr3vDuekccCNpNB2hwpwF74yc
	 tra5o83nlnR5TMkr+VGnco25MnS1xUfR/BkKoLZtMB6Dqdohk362x/yOy8qL41NcslOf7
	 frR4OD4IbgNem9LyzDS1bK0jDaQOaef9Usxm7zfn4qcbISCcVcMMJCysvh0DxwjEEakgr
	 tHWU1DjWszg6IHRy2lGLdbrgIxPYxVErXHeMVaZOVxk7pAe3Sl5Obsag/WWlNy1UhlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798182519;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J2z9Prd9doMX2dalHy8GXlAGlI888EyIALbaZ7yt6FE=;
	b=Y0BOYhTysQrhmkr5CAb6jg8Lq8hF/hE5Tkh9+1jOgpj76dxC9og9HvEPX+wOxktAa+ig
	 u2+p/thubqkfT1pkfBJvpLoK2I/9enwL7peJ16fRSzx8EwlXcnkI9++vOwOTkvoXCvCry
	 Rvcl7zzfn2xgTRu6MVGkJZweGsN8IcJn6V6GEA5N31xXG4xx6r5wZC9Mb3IOl6DqPmDzG
	 6lU94r3UFLBwoNqHAZ5l6HCxEir++3GrA0oscfOu2pEdHUzkBpjEbXRq4xwAj6Mno96W4
	 XN3E/dG2bGwunKNl4xGcSAWjTrqzXtoqXwPnThV2ow0GdXcGIOZG6BCrkjcIwiGwXvA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rpkceRx5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798182519;
	bh=J2z9Prd9doMX2dalHy8GXlAGlI888EyIALbaZ7yt6FE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KJsd+7fdxmwhDDOpbAWZPRL3/eE70zJSmkimfoCtmuNR3vP+aL1hpr0PXYypLyWw+
	 JZNwivpFZoBvcLzVx3GQARg5/+41LrNdRoXhXGiepyS9RUBAsQZavm/xP2ufQO+/gg
	 Q0g9KYq52iMOkO1BmoFXi+WgDwqsuqE0Cau1VfRHLHQ8ZDIQ+rvGFU/ICGaMOmjOPh
	 awRym0AE5jaZQtPYuK02wvwE2iimOSOII3EUYwgTwBa5kCx7OPkss0qxtGaUqHWWBg
	 DJYfIGdag2qz+DDMPIkeg0BJ3c5CJzG6bFD0lsg+yY1xgOZBYZsX0chcw6BthmoW0/
	 +iauJXoujwi2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA90A60649;
	Fri, 25 Dec 2026 07:08:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F07E12FE
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 07:08:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E26CC60649
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 07:08:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pmYuQf9sCM2k for <intel-wired-lan@lists.osuosl.org>;
 Fri, 25 Dec 2026 07:08:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AC4D0605C7
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=40.107.209.49
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=40.107.209.49;
 helo=ph8pr06cu001.outbound.protection.outlook.com;
 envelope-from=gal@nvidia.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256
 header.s=selector2 header.b=rpkceRx5
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012049.outbound.protection.outlook.com [40.107.209.49])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AC4D0605C7
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 07:08:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J2z9Prd9doMX2dalHy8GXlAGlI888EyIALbaZ7yt6FE=;
 b=rpkceRx5qKMA25I0RFOA8WwUqkEJ3jpmrGYX/H8T8dxnFaEmZS7A8mBop4lBcSKekFL13VrIFtme+Cj+HD2tfsPulVF43CrAmf4n582b7fiZ5mBTWK62ndAUGzKA9yTeQYzwCJlOFWAIcOK6Vex70fYWCuIC43h/dGFhKT0YUuZAa9ZcgKPFsTJy6e7AoIH73qBaxCZRso9y9GGVL5OT5k1vna+SalFp85ciNvfXBGgBY4yHzNXAbR8MMN8kchIGNVyxjVA0Nd/B2VA8amiq97nYVQE9hmndiA/ZbgP/Om2gs32tYA3pjEpFqrw9y9NC7bgba2xh06716CaQf8GeCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DM4PR12MB5248.namprd12.prod.outlook.com (2603:10b6:5:39c::15)
 by BL1PR12MB5706.namprd12.prod.outlook.com (2603:10b6:208:385::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Fri, 25 Dec
 2026 07:08:32 +0000
Received: from DM4PR12MB5248.namprd12.prod.outlook.com
 ([fe80::92d8:797b:4db0:d385]) by DM4PR12MB5248.namprd12.prod.outlook.com
 ([fe80::92d8:797b:4db0:d385%5]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 07:08:31 +0000
Message-ID: <2e5c75f7-0db2-4676-bf38-711298ade0e0@nvidia.com>
Date: Fri, 25 Dec 2026 09:08:24 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] udp: gso: Fix checksums of tunneled GSO_PARTIAL
 packets
To: Danish Khateeb <danishkhateeb03@gmail.com>,
 Willem de Bruijn <willemb@google.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Alice Mikityanska <alice.kernel@fastmail.im>,
 Alexander Duyck <alexanderduyck@fb.com>,
 Daniel Zahka <daniel.zahka@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, Phan Son <sonunix@gmail.com>,
 kernel-team@meta.com, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261224105826.501365-1-danishkhateeb03@gmail.com>
From: Gal Pressman <gal@nvidia.com>
Content-Language: en-US
In-Reply-To: <20261224105826.501365-1-danishkhateeb03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0013.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::7)
 To DM4PR12MB5248.namprd12.prod.outlook.com
 (2603:10b6:5:39c::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5248:EE_|BL1PR12MB5706:EE_
X-MS-Office365-Filtering-Correlation-Id: b91eeced-8b79-49e0-a62e-08df6255e229
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|261223233116899003|376014|18002099003|22082099003|261026121527099003|261022105027099003|10067099003|261026140227099003|261028144727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 0rLZZB1Fak++of7LWOKTMJ8FNAPawKx5Nq/XoahTWmqJLsQiHi3W/kyWH980zPou6d6MlqVx4G2Fsccv9d692vsOSWFmxsEMaF99ghiRmC086lkufETncUXraxFbcVeYcp3SoFh1RpbG4C/Nc8+bB/cyxx4KhCykfna6532CXMUeh3Q3lRX7O5dNWH998VLSetpRQrjr/GZi+rPdeeM7j6zXK3aPtx3tX/B+lNpnQlU7ZnQgf2ggk/OZBO27JlK1+sTG3D8/Yj3Qfbvjes+T9fjzyeG5V8OMZ9sJqfpxQUc5LO+EDDKdBock1WxaM07e9mDAyYhGFB6vlUpl5hSqtUHXhlMA2lAwJE2Ujojmxs5MzITMlz/Mv4eMLE9wYWzpgtkobC4DWyUNwCBSlBth+UouEIiCxW/IgecCFjasVrfgTlXqQKEBzZsJRtE15ofFyNTWcX+thBMy53SvEMZlWKJ1xbzPRoibAGbLnUeejuLeAy9rdcaH+X04YSlB/cUodn49hDKp/29nV+i3NfuMYbGmixI8gGHJ1oen6u0Se1JoTGwaO5O8iGhaS4nxgLXTQvug7OQ1myVzlCSBKZIPDEq/YasTBoSzX5HevKR/JxVNJ5UclO/el0dSDZ/Malov3qA+bMNWdlctCJNA/dK0AqpZooqwrl5cIO4i5YVkLxc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5248.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(261223233116899003)(376014)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(10067099003)(261026140227099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WDlPYmNLcytSNnMxcitzWmxIblVpeC9DTHhXU1pRNW5jVWNMTUlJOHY0UXJw?=
 =?utf-8?B?bkJiaDkzRXRxWHVKVmxzOHN2MjZHN3pqRHQvUjF5WWNzRTBuOXc3ZlZteGFH?=
 =?utf-8?B?UDdpVEgwTHlxM0xpS3Mwc3V3QTlqWmFWVndKaXk1QU05YWIzUWc5RnNWVlV0?=
 =?utf-8?B?RENOdHFhYnJaQmNZK0QydlJrUEJRdkNBS3JZejh2cUNJTVdSb3ozUVdPWi9K?=
 =?utf-8?B?WFc5czczZDNEQW1TSmVmbTNtOGVtQVhsWkp2bUx1UCtKeWtTVE1kVnJJWWRV?=
 =?utf-8?B?aGwxdlFLbTBuUUpvNmF0bnRXazVhWEFHZk1HMFBFVUFKc3Rjck0zWmkvcERB?=
 =?utf-8?B?S3NOc2cwdk1uWUdyYWFXdUg1em1pYlpVQlk0aHljblpnOUxndXNOaDFQb2xE?=
 =?utf-8?B?WnBaSGhMYmduNGdNMGd4VU55M0N4bXk4L1hONU5SWGRWbUlMZisyeEJSNEF3?=
 =?utf-8?B?UkxYZG5UMjAwU2hVTkFRbFdWVTBrMVVFbXJnVXVIc1Nsbmk3ZGpJenR5d2s1?=
 =?utf-8?B?ZG1RL25qUDJwUGxNT0tldnJ4MFprUmVzWXFXZVJieUVjS2VHaHdPUmUzcDFH?=
 =?utf-8?B?L1QvL3pZbStsaDh4KzFqTU0yQ2tBZVR2aFNZdHBYcHVjWURReGJCelZvaTlh?=
 =?utf-8?B?MjBCSDVmZE1YamZ2THJYZlN2Q0YyRVNPSTJQSkRGcTljOFQwUXdmM1Awd0hW?=
 =?utf-8?B?NFlRSHZkMWIvd0J3a1NMWi92WjNvdFlBVWNJWkJPVVgwNGpWODRNNkpVblVZ?=
 =?utf-8?B?VjcwZmdweXdXbFhVcm84TXI3ZDl1TnpQa0dodUxrTnlwOXd2Y2VmOVdRYVM1?=
 =?utf-8?B?OGExSkpmZlAxMnpVQXhnR2Q4OXNFcktJT0twcDhSNnZOK3pEdGtvVitGSG1X?=
 =?utf-8?B?T1g2RzdnV0lkbS93RjQ5bndGL1N0T2t5K3VoelQ0aGdYOSsxYTZkZ0hFVWw5?=
 =?utf-8?B?UnhBa0dyRDc4RzRjeUFDdXZScVJEa2hwYWpCakdmanNVd3B1UVppRWRrY2hW?=
 =?utf-8?B?SDlmNWVmbTJVR0dxRlpWMUR5VDU5bHhMLytEVnVyT0xHY05iRGxadnJwUXlz?=
 =?utf-8?B?emtYUnlzUGpWa1czQzZ2czVHZVVCUW83eU5vTElyUlpsbUptQkwxTjM3ZmVS?=
 =?utf-8?B?QU1BMnpEenhhcHV2TjhOcjQwOHR0QUlvbFNUblRWN2hSWFI1ejgvQTU3bUN6?=
 =?utf-8?B?YUpDZGVHTzgwR011QzJabVRiMUg4WWV3M29qK2Q1M3Yxd1ZKU201elNCRXI0?=
 =?utf-8?B?R1krRjBrYmM1TmE3YnMxVGFuUzMva2ZSWjdYTEI2UVZQMklzRlp0UkEyQW1a?=
 =?utf-8?B?OFRuaXZIYlJDWXgyUkVtclZlMTF2L01XbTZGRXNJdFZtTHVBUDFrL01uWi9v?=
 =?utf-8?B?Z3Z3cnBDSUMzVEhIWjM0NmtBbVJHTkFIQUhlZ0FDMEdUMUlBT1krRWgvSVdZ?=
 =?utf-8?B?a1B4SlVQbFZrZkEyZzhiZk5aSUVKdW5Sd1VTYU44Q3h1OXl3Vnp2Q2ZFd0RX?=
 =?utf-8?B?MklJTExLQ210ZTR4S0xTSEw0Rkl3RzI5V3J0UEVMVitkMjR0WmU3NHFMV3U1?=
 =?utf-8?B?MnFWajdZVkQ0UEJxbDlqZVRnUEN4ZTJ2WWdCRE5kSzdsZkQyQWx1U3ZBLzZK?=
 =?utf-8?B?d0NJNFJqZTNTR1VOYVhUYzhva29Oc2ZpMDVIbHpwNllXZ2hMK0NkMWxzWGtl?=
 =?utf-8?B?NjlqOWM4bmtDbTFyQVF6TE1oNlpTNGN2RlZOb09RSXR6N1FUQ1hHMTArMXRM?=
 =?utf-8?B?aDZ4Um9qSW9nSnBEUDBoR0JwYzhwMGd1Z3RzQlBBcGgxaDM0WGVyU1M1M1Fy?=
 =?utf-8?B?dHUzUlV1RlF5d3lDQVpRajdzZ3pxQ25CTERxdC9pM0xWNkZnUU1QYmFCK3ho?=
 =?utf-8?B?QzZ5d1EvWjVmVzJ4T01SQWUwaktqU3ZkOTJXd1lyOTQyRHVjM1c1aFBjbzdU?=
 =?utf-8?B?THJXV2NTSjl1MXQwenc0cElXY0M4cFpPdjU3OTNyRmJQYnJ5OExyMGFlemRG?=
 =?utf-8?B?djZaUE1hdnlBZ0RUTzFOcnhIZU1XTU44YUpRbHVFQ2VLUUN6MGx6YUM0TkdN?=
 =?utf-8?B?ZStyM2Q1Rkd3VjYzbjhSS3R1MDJnV0VWOFk4NU9MbHg4aTdkOWdGKzlqWDJR?=
 =?utf-8?B?KzlwWlE1cVRpVnFYSDNpS2tTUnUzN1JkWmVXeVJNcTZXaUpYdzNXR3lMaG8v?=
 =?utf-8?B?eHVqRmVQMk43YlBxUk44QnpLVE15cE10WTZ3aHJuNDVURVZ2SWVyZHFKQmxN?=
 =?utf-8?B?anFscFQwMFpvbWpSeUFyelE0bllGSjluR21ZNWNDeFlxZDEyU1FGc241aHkz?=
 =?utf-8?Q?HaDsHgZvxDSD0sCGhE?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b91eeced-8b79-49e0-a62e-08df6255e229
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 07:08:31.7467 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WH6cLoSKNxuUIobe1nAGzjTQK4Dj2qQZ0KmT8Nc7joEVrnDQ879tpf8V5+2HtJtu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5706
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Danish,

I started reviewing Phan's report but haven't had enough time to make
much progress, thanks for submitting a fix.

On 24/12/2026 12:58, Danish Khateeb wrote:
> Notes:
>     VXLAN packets that are segmented a second time in software, after
>     GSO_PARTIAL, have a wrong outer checksum with and without this patch.

You mean nested tunnels?
See my comment below.

> @@ -488,8 +488,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  	unsigned int mss;
>  	bool copy_dtor;
>  	__sum16 check;
> +	__be16 oldlen;
>  	int ret = 0;
>  	u16 newlen;
> +	u16 len;
>  
>  	mss = skb_shinfo(gso_skb)->gso_size;
>  	if (gso_skb->len <= sizeof(*uh) + mss)
> @@ -545,6 +547,14 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  						  ip_hdr(gso_skb)->daddr, 0);
>  	}
>  
> +	/* With GSO_PARTIAL, uh->len is the length of one segment, but the
> +	 * checksum covers the whole skb.
> +	 */
> +	if (skb_shinfo(gso_skb)->gso_type & SKB_GSO_PARTIAL)
> +		oldlen = htons(gso_skb->len);
> +	else
> +		oldlen = udp_hdr(gso_skb)->len;

My agent tells me the nested tunnel issue (because of
udp_tunnel_handle_partial()) can be resolved by always doing:

oldlen = htons(gso_skb->len);

> +
>  	skb_pull(gso_skb, sizeof(*uh));
>  
>  	/* clear destructor to avoid skb_segment assigning it to tail */
> @@ -573,7 +583,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  
>  	/* compute checksum adjustment based on old length versus new */
>  	newlen = sizeof(*uh) + mss;
> -	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +	if (skb_is_gso(segs))
> +		mss *= skb_shinfo(segs)->gso_segs;
> +	check = csum16_add(csum16_sub(uh->check, oldlen),
> +			   htons(sizeof(*uh) + mss));
