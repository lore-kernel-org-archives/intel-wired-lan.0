Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DE0606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 16:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DPqKH6dK;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Ejq/iDXq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7969086059;
	Fri,  4 Dec 2026 16:21:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e7rbzcq1kXgW; Fri,  4 Dec 2026 16:21:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 837FF86045
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796401310;
	b=az8XEepjQyWPdHAHQyzzRBBX9asBCy3zIpemoJsln1nhqjEoDrcYbtO+iBWUvrEl+AoV
	 9AfR+MDBMUUvPHavNhQIP9FYcshR+y8LNDd+CKm4IHWULJNbbS373nmksrA8HWVyH85G6
	 V1TerCskHozItQn8bbR59Q2FlGdcCnSZqrv9QgRbCfS5BO1VlbWDC9VFxoJ6FvB/gRALJ
	 PkzqR3+8PD6UQuDdsVGrweGRh0jHl96DSGsEryS4MEn2sHZGK5x12CYx/tU9pwgoy055H
	 6PG1l7illV5NbrDkXNWErWbD4V8hWVsjlFwcKgMTp6fNNyJoR4SZuUxALnZ26zv+5dQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796401310;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:Content-Language:From:
	 In-Reply-To:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:X-RootMTR:X-EPHeader:X-CMS-RootMailID:References:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Q8mHt4IMm52gbv64y/qDTvQUtXItMmkS1Q52t2MpML0=;
	b=DQfF1wO8dRbYFHDdI1KgsUPjG0lGGolTSrgzxUICFz9Y5C6RB+nqOKkwbuss/rWOktF4
	 RNyX14jtvKaE7XJZOSrC/FdMw88gsxgc6qIkVj+ZYoWorNtPoBPiVjkuARzt7KaZSZPn0
	 ESXUo5oqIgPl+0OOqvfaXINWPJv1LUMdzZd1eK+b5E3fUIzbIl7EK9R40x13VQbSu4izj
	 5tiXhDaXk8v2/m0PRKC0hwDDW6V5yI+ack1acnr9J9z4SJZL8SmRprZbN3GK/yNLILliL
	 mMhmPMbiwnkMca5077DC3hMYHr5NSpbrtVj+mG4LwuAFhCRsTGt60jEVzXVSFNOdj/Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="Ejq/iDXq";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796401310;
	bh=Q8mHt4IMm52gbv64y/qDTvQUtXItMmkS1Q52t2MpML0=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DPqKH6dKFggmUAkgq+eukZL4dKO0sO+tlIrueOiuBGkOXQ/ZIJqJKXHRXqcfmCRGB
	 8idSLdGSTpNq/5HwFlnZG8KH9UIIpoU8g1ZLsrYcWi5htEJON9ae+MyvP7XBBDRumX
	 KM7YrlFS7JQhdz+L+JzgeQkbiOCNvUBvggzZ29/GNt5nSoXejN/MoQLRtG3uG9AeRA
	 jCgewDmjkNNbOhzpBPwR5bya1HzO/CVBuA/aYxaf/vOvOLCgrBoIE++wbC/mH/8g3H
	 ZMy1icnykIpLJJsqaIVUii9j+/FhBPAFftZLquGiIHxK0FYF8wnyEIRU9q3bR+V+Vh
	 tVn0Nc4+L/AXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 837FF86045;
	Fri,  4 Dec 2026 16:21:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E4C82A8
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 10:33:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7460684625
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 10:33:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8f1sMVusywk7 for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 10:33:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AF620844AB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=210.118.77.12
X-Greylist: delayed 536 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 04 Dec 2026 10:33:54 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256
 header.s=mail20170921 header.b=Ejq/iDXq
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=210.118.77.12;
 helo=mailout2.w1.samsung.com; envelope-from=m.wilczynski@samsung.com;
 receiver=<UNKNOWN> 
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com
 [210.118.77.12])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AF620844AB
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 10:33:53 +0000 (UTC)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261204102456euoutp0250ec4cc9a302df999ac7a9caade3c08f~uBf97hKCt0051400514euoutp02M
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 10:24:56 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261204102456euoutp0250ec4cc9a302df999ac7a9caade3c08f~uBf97hKCt0051400514euoutp02M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796379896;
 bh=Q8mHt4IMm52gbv64y/qDTvQUtXItMmkS1Q52t2MpML0=;
 h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
 b=Ejq/iDXqLkQu7DcvsXMGnvXlnrlq8yUaJ7jrD/sCuOjivGR/vw3qIfNHqDf+wDsj+
 VCcDQNVuhRGH2H5/kiiHi4ffRJkx+EvPKUWcIG5opcR0yreZbvqldLGJQGgH9nVRv8
 YtHIqZhCp+tLsWmWyh+E5B/hBYrN2uj37fVkkLIU=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
 eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
 20261204102455eucas1p15b1f1bdc59e3bbc6d67eb44199113eaa~uBf9DApld1986319863eucas1p1o;
 Fri,  4 Dec 2026 10:24:55 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
 eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261204102454eusmtip1d24dae09c6c5d64bcb48610cbd052dbf~uBf8mPl1e2149221492eusmtip12;
 Fri,  4 Dec 2026 10:24:54 +0000 (GMT)
Message-ID: <21ddc233-c57e-458f-97f3-63771d7fc6ea@samsung.com>
Date: Fri, 4 Dec 2026 11:24:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ice: Do not free a preallocated node in
 ice_sched_add_node()
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>, Yuqiang Sun
 <izaiahsun@gmail.com>, anthony.l.nguyen@intel.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <66f02676-a5ce-4e5d-9bda-26e23fe91418@intel.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261204102455eucas1p15b1f1bdc59e3bbc6d67eb44199113eaa
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261127100723eucas1p278389983a51a1f070f5b3944b753ca8d
X-EPHeader: CA
X-CMS-RootMailID: 20261127100723eucas1p278389983a51a1f070f5b3944b753ca8d
References: <20261119055731.55798-1-izaiahsun@gmail.com>
 <CGME20261127100723eucas1p278389983a51a1f070f5b3944b753ca8d@eucas1p2.samsung.com>
 <66f02676-a5ce-4e5d-9bda-26e23fe91418@intel.com>
X-Mailman-Approved-At: Fri, 04 Dec 2026 16:21:48 +0000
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/26 11:04, Przemek Kitszel wrote:
> On 11/19/26 6:57 AM, Yuqiang Sun wrote:
>> ice_devlink_rate_node_new() allocates a scheduler node and stores it in
>> the devlink rate as priv. When the parent is set, ice_devlink_set_parent()
>> passes it to ice_sched_add_node() as prealloc_node. If allocating
>> node->children fails, ice_sched_add_node() frees the node with
>> devm_kfree(), but priv still points to it, and later rate operations
>> (setting tx_max or tx_share, or setting the parent again) use the freed
>> node.
> 
> nit: commit msg is too verbose
> 
>>
>> Only free the node when ice_sched_add_node() allocated it.
>>
>> Fixes: bdf96d965a20 ("ice: Add an option to pre-allocate memory for ice_sched_node")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yuqiang Sun <izaiahsun@gmail.com>
> 
> Thank you for the patch, and props for resolving Michal email to his
> current company :)

AI agents are getting good these days :-).

> 
>> ---
>>
>> Notes:
>>      Bug was found by kbound, an internal static analysis prototype.
>>      The fix was written with the help of Claude Opus 5.5.
>>           Compile-tested only (x86_64 and arm64 allmodconfig, W=1, sparse): I do
>>      not have E800 hardware.
>>
>>   drivers/net/ethernet/intel/ice/ice_sched.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/ethernet/intel/ice/ice_sched.c b/drivers/net/ethernet/intel/ice/ice_sched.c
>> index a5c7a4e1ceba..dba6cc912b7b 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_sched.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_sched.c
>> @@ -210,7 +210,8 @@ ice_sched_add_node(struct ice_port_info *pi, u8 layer,
>>                              *node->children,
>>                              hw->max_children[layer]);
>>           if (!node->children) {
>> -            devm_kfree(ice_hw_to_dev(hw), node);
>> +            if (!prealloc_node)
> 
> this is correct in machine-code way, and shortest possible C code, but
> semantically wrong
> the condition should be `if (node != prealloc_node)`
> 
>> +                devm_kfree(ice_hw_to_dev(hw), node);
>>               return -ENOMEM;
>>           }
>>       }
>>
>> base-commit: 6055ab4d82e42de89871db03045b568ed706ef50
> 
> 

With Przemek comment addressed:

Reviewed-by: Michal Wilczynski <m.wilczynski@samsung.com>

