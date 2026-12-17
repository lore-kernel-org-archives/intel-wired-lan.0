Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2921F606A339
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 19:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CM0ht/Te;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=GIiZFxQg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 013C160F07;
	Thu, 17 Dec 2026 19:13:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qou2MA3t-DgP; Thu, 17 Dec 2026 19:13:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 558CF60F29
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797534818;
	b=rfc1aWW/Dymv2wK9dhYaDxCsmrtwryRRFgnmGQkESj8eLyXdknTPRk68kE58n80A3Bm+
	 gc6wo9CgGNS9Smt5r2yZhbR6DlSPHl1FSZMX7gnsv568B7V0mvUETJsgPrLUQm3fq4Nmf
	 BVDYJcFIQoZQE/gfKl9FaLyTRv5MhyqesW6hcLosxLZrayZ78YgeQHRNHsQ6KBVHoOpxo
	 0yiMr8ijxH0eIG6W8m0PYk6uMABcIKFMYE9cOvym7hNL3QHMMMZHAkZtdogtvFYJjpGmP
	 v/y5wlyLJ0irTv5Q39CPyYPmf9iL3W/+gR9U87POqmzeZgeFNR+VrfTOhdllfySuOOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797534818;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rHEr/JQrFTvIcG0wLDF6umDSsvF2Yt57+3WRKkvwwHg=;
	b=NxTQKrLuljficwe9l4isfoP/LwE53sahMRb8FSdH2O16cl8d5KlzWsJuYm8v576B3NB3
	 V2q7VB/qS6Odsk89/TPgrLmEOGyjuY3SBBxxCur5ZQXQIsnRlIFzl/3znK0swHIBMHuN0
	 +PfOnHrpvGQUKo0e9OsyxiNIlsaoJmU/RqEyWI3XJXeh+EwRfatnZTo+GGUwtSyaa9cUL
	 k78bo5/lUTk/W8c61d6SWqfabIorjEM1gfGOuOHMC7pJvTIz/Gq+NCw7XQEoTwdertOZp
	 MVoZKVxmrl0YVKrMVvei/9GhkUo7san0+wt1DDARn1SG/zGB84sFGXbX2dnA9aN7Skw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=GIiZFxQg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797534818;
	bh=rHEr/JQrFTvIcG0wLDF6umDSsvF2Yt57+3WRKkvwwHg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CM0ht/TexExeCSgxrwlEazeihaCG1JJYw7SdDwdBbroq2rymSrGxSZZkk6GnIvGwH
	 MNqH+1ZxRywn07mh6cMNLIbhStzE9nfwDzKrSCaBrShVVNqug4FnhEPvq3n5A1a/qQ
	 tSK+IH9QqAn54ulIC37Yh56NsKSproSEIVq6XVTVBpBLpFFd8vAcia62HPh8/8Tdto
	 C+Rx2H8T78z8lloQUkmVz5ftAuxpQTnWToBx0xdqLYz6OlkfLwhEarBQAwJ0j+YErG
	 d7lzZkz6Y5Ffm+nuMlOG6F7nNAgjKrYJRf8BUiVIZXlLbJALNeZ2sLlHgSwgrKzXzi
	 zUe7WAIQ7u9lQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 558CF60F29;
	Thu, 17 Dec 2026 19:13:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 584A1C6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 19:13:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 49B6D60F39
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 19:13:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 80S3TvCB1xa0 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 19:13:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8826560F29
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=GIiZFxQg
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com
 [IPv6:2607:f8b0:4864:20::630])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8826560F29
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 19:13:34 +0000 (UTC)
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f045b921caso6380915ad.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 11:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797534814; x=1798139614; darn=lists.osuosl.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rHEr/JQrFTvIcG0wLDF6umDSsvF2Yt57+3WRKkvwwHg=;
 b=GIiZFxQgZ5z96sATZOo7tENzOhVriLXd30wtpbt5oKoQDMIonc6EYZ1He5UisPgKZV
 IMCgokmhKy8iBRjXFTMgtfjsdIi8cSw+G6jWXM9njmSi5xHJ6H0G+2anKkk0Mr80DYWC
 stglhnJ5qDFXni49IZexrsfpdPO1idG9UYngUDGK43wgk6zsmXZsGLPjDtJrEcJGe/RN
 V9h1sCMD4FzNYVxoy/RNCjtqqudV2bAGgf8Q59XqNaS8uhGQdso87FKZbsNJRYOzsV+S
 4x41FxGkB3xIczz2VzWS6k9Cch/ZzyXVudHqr85eBOyXWl3Tjm7igSnfqt0dz+o/zHzJ
 3NXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797534814; x=1798139614;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rHEr/JQrFTvIcG0wLDF6umDSsvF2Yt57+3WRKkvwwHg=;
 b=Q3ZlvqLrTVOaL7ZGjpR04n6Iv5ZtmI3A/Ne0Ns5bkY2LiF3qDxUzOZAEWXyOZDPUdx
 vl+pxmqYTx8uMPKd7GWlJVdVJ5tR+TY8TVYBSuhxEfdSPMWPmqm5scoLDKFxjUMin6wG
 gB/dQhKwfk4CbLEiBbElsMXZHQNGPSQn9PxXvA+RmkZ+2blYJO6PRSDpNtujJYW2UhDi
 vjOCrCDV7sToxMjKltlLLDvTgmdDk7PkNXW8gAhXfImZUtwD9pogs6wyIfbN9PFyuyF9
 pE9ZwVVBeGoSaOmqZPwZ5KG7s/gUSsYFxRQwROv/BznvzV6akgH/gQQwkEdHVJYvDO+H
 oHfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE0Zic2tWiWUIf31QHp1TmvIQ13sVxmWvwvK6QzEu9Izj/qE2ZmcDf9gyJeh54aYHB2+IwkAreyjysSgSkOdic=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEXZtzHQeGo1nKdlxLD7VN3OIG8mwOm7Z134qN866QzD0q8kwQx
 ATUniIe+bBYpKXtLDdGmSJPSZfuNh9sRHQU8FvRZqMN2jRqQ5tJjjpMox2NQSxWN/ncjjASng60
 mYZma1NdOmg==
X-Gm-Gg: AZFdTZcTPVsTfIH5TbWwT0nRxT1DAXxTDxwarMsF4rni8sTM5TyZrho3WtqdYqAtTqN
 8UkAo0mIAItb1FoDspY4pfHLb1iszFuU0S7JxbW4An3PokCnwxcQbEA9cCvMyUEIpfmGZ0ftM9Z
 rnV0KfeF6/gsZSv1VdP4iPpzhHm/zfB26YnSK1jaWuP2c+iGH1NyKMpnRlyskhRx0TjgJ32eSSs
 Bfd5CLcFzL1q1l+8onU+6XbYrY+VubtoAScEzXeBYlo90q7f+uU3PI7VdiXC+mpG7uaMZ6Pp54U
 cRQdNAXiMt26OGRkuQYkW0Ia+aeCB6hAvWm+A6TNBqtGeSEP0ih6nfeKmdVttJvFGKcc7Dnx83q
 ebnIwEodSNdw3+nvzLFyR5WqQ2kR87q9xzNcGYbfUaNuZC3OFrKmQ59qQX3EmC7LMfW9Imu1muN
 zB9U8wyobznWLPMyhTqEG0kzl5o0Wu+T7f0QpCzCMY+VYPXYrVcIRlDheuxYqjLpV0ODJopaeRM
 kE5i+IFhHTK9rKv53HilM99Eyc4GpwrUhU9GiMuamEXcRioingC170g2HHbofSfZGy0sz4OxQjd
 0DozMg8Sa2GJswxmrP+pkN/KYLrN/sfLbocFUQVuWqrsucsvczJJedViLlnf8cXxhmcONR0I2Iy
 7IDKCCsMWeBxSaHKg
X-Received: by 2002:a17:902:f789:b0:2e8:18ca:5f46 with SMTP id
 d9443c01a7336-2f548ed46e1mr24817465ad.14.1797534814408; 
 Thu, 17 Dec 2026 11:13:34 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net.
 [75.157.214.184]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509cf900esm81772425ad.69.2026.12.17.11.13.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 11:13:33 -0800 (PST)
Message-ID: <eb70bad6-0545-418e-b634-d5817f94ec1a@t0.technology>
Date: Thu, 17 Dec 2026 12:12:08 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
To: sashiko-reviews@lists.linux.dev, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
References: <20261217184937.29985-2-gsmecher@t0.technology>
 <sashiko-outbox-275979@kernel.org>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <sashiko-outbox-275979@kernel.org>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 12:03, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ice: uncapped XSK rx_buf_len overflows 7-bit rlan_ctx.dbuf on
>    large pages
> --
> 
> commit 14512a35c49b33dfd80e47afa28184860810eef9
> Author: Graeme Smecher <gsmecher@t0.technology>
> 
> ice: set the Rx buffer length of AF_XDP rings
> 
> This patch sets ring->rx_buf_len from xsk_pool_get_rx_frame_size() in
> ice_vsi_cfg_rxq() when an Rx ring is configured with an XSK buffer pool.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
>> index 3c44e112acf96..d4cf021e0fa20 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_base.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_base.c
>> @@ -673,6 +673,9 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
>>   		if (ring->xsk_pool) {
>>   			u32 frag_size =
>>   				xsk_pool_get_rx_frag_step(ring->xsk_pool);
>> +
>> +			ring->rx_buf_len =
>> +				xsk_pool_get_rx_frame_size(ring->xsk_pool);
>>   			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
>>   						 ring->q_index,
>>   						 ring->q_vector->napi.napi_id,
> 
> [Severity: Medium]
> Can this overflow the 7-bit rlan_ctx.dbuf field on kernels with 64KB pages?
> 
> xdp_umem_reg() allows chunk sizes up to PAGE_SIZE, so on 64KB-page kernels
> xsk_pool_get_rx_frame_size() can return 16384 or more (e.g. 32512 for a
> 32KB chunk).  ice_setup_rx_ctx() divides ring->rx_buf_len by 128 into u8
> rlan_ctx.dbuf, which ice_pack_rxq_ctx() packs into a 7-bit field (max 127).
> 
> Values of 16384 or larger trigger a WARN() in __pack() and truncate the
> programmed buffer size, and at 32768 the u8 rlan_ctx.dbuf silently wraps
> to 0 while rlan_ctx.rxmax stays 9728.
> 
> Clamping ring->rx_buf_len to LIBIE_MAX_RX_BUF_LEN, matching
> ice_rxq_pp_create(), avoids both the bitfield overflow and exceeding the
> hardware single-descriptor limit.

I will follow up with v2 (clamping to LIBIE_MAX_RX_BUF_LEN as suggested) 
tomorrow. Thanks all.

best,
Graeme
