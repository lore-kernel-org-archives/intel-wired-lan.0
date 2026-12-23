Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7AA606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 02:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=vmSyAmck;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=AUp3fwd8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BAFD280DCB;
	Wed, 23 Dec 2026 02:13:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0L01Ej5eMWpT; Wed, 23 Dec 2026 02:13:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 36CD580DF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797992036;
	b=lDtYKZ28pKOWQfl9/8dEGpDx6i5xqHKe6unj8jlJ3/LfSZiZwodJ0z3wU1YA3L3wIkko
	 itB5GnWKNObtJMtDhQxS7qNb59XlT7Yv/v3CXpBl7xRdYUh3VkryO+NPk2gqCPNDFBNPA
	 iHjvF8Nijll5MAJhLe9UVMPFVEnXf+SS4CficIOzo/lABiVmYCA7NizpB+tJaez+59zcU
	 ViZwomv8oDHbAweSwR89g70Ex1WYjwBPHsXsN0pxAU1CQZMmhVC81300uwanzbdjHw/cp
	 Sf/1IKLRBNxA1ciZYNO29oD/cd+kSoVMEdZEehmrkPCWe25tQ8LxHzEmvuBpdE/w7OQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797992036;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=m/vJI8BiHjQEPhCL6G7MXoLeHdt6HfX47RsJiIdAaXc=;
	b=bfyJ1kG1KTyOwpqVXjBatytqOHruwoGH6e5uQjPac3BRYBBdB3tDNj9q/47xcDCBbXlm
	 OhR7qLcRQ0+xXCDUWMe+lvl48AUvuKoJfq05lyM66erYf9UCUlK/i2PJRsAW7t88y7aK/
	 cKdBzrxgWEKKj9TWBve8tpSXHMD8M4NsJbR8RiLW7rlpBkPPIzzWMJ03xj63l3GuyMiGg
	 Zzwd/Ah+n0xTfJF7UXizcR4yXuits6u7GHFR5qH+LOgXhMS4CnWerKu0ii35CI4vxxOcm
	 IYCvnwuxKRNFqbiUuGCrBwndjT5SojPM7vnwtHbD2ofF3CTmpoRwAHvzKIxBkn9xhlA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=AUp3fwd8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797992036;
	bh=m/vJI8BiHjQEPhCL6G7MXoLeHdt6HfX47RsJiIdAaXc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vmSyAmckc/z0OEu0SIN1o1EmHvwwCfKbm/31ah99xyW5Fqsr7em40fKu91adk8bD9
	 RbZYViPhfzGCVmIwh5D75vWOWQSsTrywCmd/ARRmBJ1on7gjr8MVmJROdSijvWn3Hk
	 8N1Wp+4ruuDvN227CdZGtRMRmoYFXpQtN2v65p1rplfXy3IK2GoCF6TXpJaWKgYdz7
	 fWszVN8Mg1s63pWzhngfgwSejoPtXvrsL4fOhCYYLq8Bz1OOLKKjSSO5gh9Y+OSQUP
	 ekWcU2y3jyvKA2QI3c3ordIR2faEUsc9SD31+JUe8W1BCZBd0KTTIzuCP1xtdAv10N
	 NrFwg7S1Miw3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 36CD580DF3;
	Wed, 23 Dec 2026 02:13:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C448735E
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 02:13:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B5B2880DF3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 02:13:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lq4BlwzRHdFg for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 02:13:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C744880DCB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=AUp3fwd8
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C744880DCB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 02:13:53 +0000 (UTC)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8f23e273f34so666056b3a.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797992033; x=1798596833; darn=lists.osuosl.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=m/vJI8BiHjQEPhCL6G7MXoLeHdt6HfX47RsJiIdAaXc=;
 b=AUp3fwd8d2OvMo7a3WmTBv2bwu6GF8j4tw9GV/uP/gKfKi6KnZjmBpYnETU1I97Lau
 UOuyWvmTFYN5i+Vx/ni8+A6xWDNGfb3b1FoPeqsG0Xlw0luqmy4JIVsZoXDBBJDH4yta
 EVYw0EsIv8bcZxQMq5fXaZWzHzHOk2HlN3Klt/4o9F7Vr8Nz9OmcMHjLKFNSIl1cyKo4
 jMwA5TVK9bj/WwWlI4H75jN1N074y1VH3H+AOMEn5tpL+GGgZulwjnIY0uYSz8unXEjB
 mkBkuUmOlDnpYNKSgWxi+ohM/0jUxa4rnD1I2jveyEkHNEQU7uJOHrRpA9t1QfnzErOY
 SX5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797992033; x=1798596833;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m/vJI8BiHjQEPhCL6G7MXoLeHdt6HfX47RsJiIdAaXc=;
 b=yOeVJWokCLWZuI4Y4AiHhbYXOtTDUExTuwXXvVicW9dNGAFg2bJALTTCT+uMsK5rjV
 5ENgxuBQpw0KRicpnkYieR5QtCeHh8d8MB0nXtKOzjWs1qMHo2D6K5PSJODI9CjfeCs4
 G7P0nJiYon9I0YpNSn5NeizrXKt+Sf7udHj+TNKQ2oUySyGbCJz3A7VDlfVhhBUS8lR5
 nnKRFpPmBP6RFeRzhO1QxP+GpWj7YWkzLkMR/AFN3LlPAXaboUFJe3h3C/oAX/J7oTp+
 h4sTGRkcxMU+5uiX3Dt+ynbcnxLBG06PAHCVk1+c0taMW5cpj+7wn/c56STCM2A27sIy
 xX3Q==
X-Gm-Message-State: AB4q+uG6w0VaK54pS/gskaIQGGM+5smhHejLQo3EriEFmB0SdOkH6JAz
 KqRlQRMO5LCOVIrbRL8EijcA/rTDiVh3iMcqc0M27kptjiQjvu4Bu++xp3RWK9PLn0c=
X-Gm-Gg: AZFdTZfeiQsFuAJulF32PU+/rem7A4CqLu5dtmcL2qnb3YIXpwRQjBoQcREMicnrHt+
 ecP61YxKlCoL3bWUS0nP3/aYUTVY4Nx/7naZ5Eiw0MxAjJDD0gMXsWq+A8AjocO5nMQonnJkFfr
 bNriubzxso255mpvJQnfqc41teSKUbYBikS+NWQPaDD16dtXJpouclpF0V/Q+NRt6yNdCGvnzs4
 lPjviHbXO7nRWIWBSSNEIHlijMhIk/XIOrk2LR8HCHuTj9dKNpXjEdm3jsINlXqC2HtqnIFz8iR
 ib1xxDt0WC92wJWVVr2hFZ/pCxdZDn6yQ0ll/OUqnmnu35scagwprz9JiZrQy6EKHnwYPzw/VEj
 Oa00T7AE/cPdPUtyQaS4Kv2ZVLBGVQhshZX+fOxaEiUWC6wmsFqZ2h3SPgkvoteC/RzcGCFTgv1
 2ElQOUPSP6XV8dW3FfUnUCdheIEIbSEfBzS0P2VMITnpCuwCDvRmO2+zlc6MCy9A1bGLBDILYWN
 YumrBMNMv0egWNskm4Ta/r1S8Xqj8wdBdIILm8V8dORdPh+O3AmQb96jmdW1xhTc6SZg4DqXRO6
 jwpbVbIkAMXalfBHOHWULAZp0j/n13RiWSFOBrGdE2SiAv5y5r4GVBnFHAcP7A==
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id
 98e67ed59e1d1-3bbc4060688mr2781811a91.46.1797992032725; 
 Tue, 22 Dec 2026 18:13:52 -0800 (PST)
Received: from [192.168.0.226] ([142.179.127.166])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbe762eb75sm267633a91.3.2026.12.22.18.13.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 18:13:52 -0800 (PST)
Message-ID: <155824e5-b740-4fe2-8c5c-bfbfad970405@t0.technology>
Date: Tue, 22 Dec 2026 19:12:26 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ice: xsk: fix leak of the Rx buffer array
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>
References: <20261216231711.8020-2-gsmecher@t0.technology>
 <ayr8goQim7bviVN8@boxer>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <ayr8goQim7bviVN8@boxer>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maciej,

On 2026-12-22 15:41, Maciej Fijalkowski wrote:
> On Wed, Dec 16, 2026 at 04:17:12PM -0700, Graeme Smecher wrote:
> Thanks for catching this. The fix is correct, but I would rather remove
> ice_realloc_rx_xdp_bufs() than fixing it. We have a good clean-up
> opportunity here.
> 
> It is a leftover from before the page pool conversion. Back then,
> ice_setup_rx_ring() allocated the rx_buf array and ice_free_rx_ring()
> freed it, so the zero-copy array had to be swapped in and out when a pool
> was attached or detached; see:
> 
> 617f3e1b588c ("ice: xsk: allocate separate memory for XDP SW ring") and
> 7e753eb675f0 ("ice: Fix DMA mappings leak").
> 
> Since 93f53db9f9dc, rx_fqes, which shares a union with xdp_buf, is created
> in ice_vsi_cfg_rxq() and destroyed in ice_clean_rx_ring(), so there is
> nothing left to swap with. xdp_buf can simply have the same lifetime:
> allocate it in the XSK branch of ice_vsi_cfg_rxq() and free it in
> ice_xsk_clean_rx_ring(). When the queue pair is running,
> ice_xsk_pool_setup() reconfigures it through ice_qp_dis()/ice_qp_ena()
> anyway, so it does not need to touch the array at all.
> 
> Something like below.

I agree this is cleaner - it worked on my e810 (including kmemleak). I 
can send out a v2 tomorrow, but really, this is your code and it seems 
more accurate for you to take it over (with a Tested-By or Reported-By 
if you like).

thanks,
Graeme
