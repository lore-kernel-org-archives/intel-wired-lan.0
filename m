Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917DC606A32C
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 22:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FrWeYTJa;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SEm6py48
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A1B3606F5;
	Thu, 17 Dec 2026 22:14:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uHq9D7sEOBFV; Thu, 17 Dec 2026 22:14:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 38E77608B9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797545682;
	b=OhbQJLsInetYUGBQ50egvHkTSnjNhIc5S+8BZuNChvXRQr8qG5XOrWjX4akb0FFncvfJ
	 eo64YvxbVkmMY9xeqxcIvCC+a/RlfKuu/q/ZSLqrMni+EXllTpb3pjgrEhNyIGswp6mk2
	 11tAgXP2EReFRHtmLGnr00Cn4pA8HY1202WgCY8phX9zlD0hQxcrdH5E3KaLELxcLe1+W
	 aSenFE6dG3C1o632mv/alhNrWbLFHLtHrwnzfhckEomI6Q/bEn8TnfiEyxqn2/VepskEh
	 wkCLJ/d/6l/eXMqB9aTRmjj0jDf2eElnEqrQHAISWbazMoy+Vz4B4TTLRFYNzM8XMOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797545682;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yEg0XY91hlDirmgnmnxsqXHe8UCYplzVaUZKFnBTOa4=;
	b=hGLofLeGPV4q3DkSoDppTuKHidBnVpyCq7ijbjGWqc3f31dddCkKA7mcXUlyU1oQzSSi
	 zAZ+gzg7zUTtvOnCIHvntC1jh9XJpqIPHVwhLUu0rORRxLUmEU45TM03ZCqFS6Wvnnnag
	 78t56HtLoEUz6LmWuBWWHb7Pp0wFnarhygT8aRc40Au5DN+rtHk0tMOuspJrrAIr3Q+Ig
	 iDr50QDWKYOoA187CEpCKrC2u+ALmND/n78LNvNeI9re22Io2N7VphDYl2oP9zKx+uIWO
	 x+rLdF3rhBSdNz3zs5Ob7d3TRbZaaW5hs+PS5gqS3SzRo0ITmMFl1Hw/vQY428McIIQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797545682;
	bh=yEg0XY91hlDirmgnmnxsqXHe8UCYplzVaUZKFnBTOa4=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FrWeYTJauah65JfMuQMkTaE1/7iPMoZ2uJOhWgvECZXfO3O1+ohz/69/Cy5j+MGsO
	 K4UI8oz3nPgC33THokHNuz5T1NcOoiaNCXAfk3LRDiqVuencH4n/0Telq+hgTbbrfp
	 CZVFUpyC3WwKDD5v+kF5Wh/Gtmus/pMTLnYW2b86Z8/ZQ8xcCew1Ne5dVxb0q7K5sN
	 pGoO00lCEJ+8CtN9gzq2eLpsi4JDnn0r49oaEzu8PaUUtvzfcjl8Ue1oMWtcJbsUc0
	 cpjXZMHM8apnfZnlU9DUFVaHZUub0pzpq8BVNOqlEkv75smBKo7aQNnfAWUCqS8STn
	 EsI2Pv7bO23+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 38E77608B9;
	Thu, 17 Dec 2026 22:14:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D8E33111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 22:14:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BDC5540C5A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 22:14:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Z9LthtxXdSB for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 22:14:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AE6EA40C14
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::cc"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::cc; helo=mta1.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=SEm6py48
Received: from mta1.migadu.com (out-204.mta1.migadu.com
 [IPv6:2001:41d0:203:375::cc])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AE6EA40C14
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 22:14:37 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=sZCVe9C6eeJhRZPo0YtYq1HS0ZWch0ygc8dgFq8EJeg=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797545675; v=1; x=1798150475;
 b=SEm6py48JI/fufH89c8a9X4vC6k+7IvxP16eNtIN8WgGoWvU3TjCSdJph2C2HiWBGarWUM8Q
 CbqMGci94yX8zwjYB4yuEKztryz17G/1m6FcUqjlUkPOiR+UbhP+tPCqASjJyiAEOxUc9HiwGIm
 zvNzseyc8TX8JonLjMiIsMNI=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id 603494d936297cc3;
 Thu, 17 Dec 2026 22:14:35 +0000
X-Mizu-Trace-ID: 603494d936297cc3
X-Migadu-Flow: FLOW_OUT
Message-ID: <d608710f-3f2a-4284-acae-0e1ec4d8fad2@linux.dev>
Date: Thu, 17 Dec 2026 22:14:34 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v5 2/5] ice: add PF to PTP port list only after
 initializing
To: Jacob Keller <jacob.e.keller@intel.com>,
 Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-2-04afed17f504@intel.com>
 <sashiko-outbox-269716@kernel.org>
 <2f5ef9fd-766c-47a5-a3d8-3004763e9366@intel.com>
 <8e0d7e81-de5d-4239-9e6c-68688ee85522@linux.dev>
 <2158c0c6-5703-4962-961b-7a20f877e575@intel.com>
 <5f4e899a-f7cf-4a97-94b0-44dbb7762054@linux.dev>
 <eb56769e-e248-47cd-bd1e-6978f385e2cf@intel.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <eb56769e-e248-47cd-bd1e-6978f385e2cf@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17.12.2026 17:25, Jacob Keller wrote:
> On 12/16/2026 2:58 PM, Vadim Fedorenko wrote:
>>>>> We really should delay ptp_clock_register until everything is
>>>>> initialized. I'll see how hard that is to fixup.
>>>>
>>>> Ok, as you are already thinking of how to rewrite this part, could you
>>>> please move periodic work into ptp_clock_info->do_aux_work. That should
>>>> simplify worker management and make infrastructure work easier as there
>>>> will be common name for the ptp worker process
>>>
>>> The reason periodic work today isn't part of PTP is because the work
>>> task was previously required to execute on each PF, since each PF needed
>>> a cached copy. After patch 4 of this series, thats no longer true.
>>>
>>> I was hoping to get a chance to send some of this series (well, a
>>> version of this patch and the semaphore lock change) in this window
>>> assuming Tony gets some space before things close. At this rate it looks
>>> like timecounter as a whole must be delayed.
>>>
>>> I can include a change to switch to the auxiliary work thread after the
>>> timecounter changeover, would that be acceptable?
>>
>> We are waiting for other patches to get to upstream. And they are
>> blocked on this change. We can make aux work thread change as a part of
>> next work.
> 
> I'm not sure I follow what you mean here. Could you clarify? Do you mean
> that you're waiting on other patches that are dependent on this series
> (timecounter work?) or dependent on switching the aux work thread?

We are waiting for patches that depend on timecounter work.

> 
> Do you want me to include the aux work thread refactor in the same
> series as the timecounter work or hold it until after as a separate
> work? I'm ok with either since it seems likely that there won't be space
> to submit anything else for next this cycle. There are only a couple
> days left and the Intel queue is still blocked by XLVF. Due to that, its
> likely timecounter work be delayed until the beginning of the next cycle
> in early 2027. As I explained earlier I can't do it "first" because
> currently each PF does work that we need to merge with the cleanup of
> the cached time value.
> 
> I'm drafting a version of the aux work change which I plan to include in
> v7 of my timecounter proposal.
Oh, that's great! Let's include it if you have it ready.

