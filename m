Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8E9606A336
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 06:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=KxWj/uJS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YvSS1/E1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8136840669;
	Mon,  7 Dec 2026 06:05:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qn6TAD7kPm7y; Mon,  7 Dec 2026 06:05:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6BD0C4066C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796623537;
	b=sJVlQ7Wd2Snd/l22mgXFAIYN30CGGY6ZCA8KmqwGFcmKX5krEYUcfIu4L+VC78rLRg1F
	 3EjZUcgSOKDo072F98j/0hLjzVuevWTqWTIdCJoVYOiihUa6A3d7QtDDdaC8hcuLsYqlW
	 X/wkrBfoNOrm0Kud5xbrFvO2brt0dzVltVszKRGr2kAfqw/TOiGPVg2GGmKrdGyBZFwfq
	 6pVorZJ1suugnlN9HdQJZ4B+CEe9zqW7O82qepzyQGOihIB9/9sv5pY9Np5MHNtC17erK
	 TFkUH/H3msmZ88HmGydfO39m3TeMWck9hBAen7xf0ISVLesJIOoV9wIRZiq1vroKA8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796623537;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1N1NQAt0sa8jV8f694uoKMtbKYFudrvGIl0fouTcBX0=;
	b=Oy7EwunR1NL70bKJvzfQdm8KqmlB1nDVmb8KGKC0N7Gw0Igf6AkJ1oPoj3PZzyvTNsxW
	 vYbiSVm0mXPfZ171kmXcLlsC23Jmwrt0kZ2AaFdAcTd95oCV3gbjniuYfw+P/FNA3syHJ
	 ro/Ehe6n51o03jbYDilO81idLgQDIX4J5EYnME5qE0axpobcvJbl4aqGijpNvGJQajejr
	 XF+NqhHwyft/3NU39YX1JtlWwoYOk5zQE62NaRjJGaIUsJnRPm/MKAFeAV1hl8cX9053M
	 F9CxArdwe7c5pzalIZoGnWPEdQbal85kp3N60sErguU+dtK2oblQnCTF6oQYsCQr+6A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796623537;
	bh=1N1NQAt0sa8jV8f694uoKMtbKYFudrvGIl0fouTcBX0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KxWj/uJSTakDE7x9DR5k7v/BraHkd0JLINRpsWGPjMwBVOuuDb2eV1Ty3/N505uJw
	 t6ljTPQiudfYfirMi56JN7RHx5ak4QpGwVCMYgjeC1er+YzST0jvxOZghI2hzlSFGJ
	 ewoWilRx7Gpk1uFk7ovBl2vYg3TZDCp47DRKaJ42rUYST49OB6KS2qlwfbYiRzUj0X
	 BLwpWVP24krxU34lV9uNc9AMgZMYU6aU3aRmuNIgLGNbCD0PkTC9e7SJcAZ76/kgTb
	 dh1oyHZrLXs+t7XRBg3HeDf3Yt0rBUxdmOFfwkxT4OhZtGInWv3G0lhGLwu3lBBWc5
	 IXBkMSoP6xxfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6BD0C4066C;
	Mon,  7 Dec 2026 06:05:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D9E792FF
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 06:05:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CB6E9606AE
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 06:05:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vGltL0SrFXCi for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 06:05:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B440E60634
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102b; helo=mail-pj1-x102b.google.com;
 envelope-from=mohsin.bashr@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=YvSS1/E1
Received: from mail-pj1-x102b.google.com (mail-pj1-x102b.google.com
 [IPv6:2607:f8b0:4864:20::102b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B440E60634
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 06:05:34 +0000 (UTC)
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so1302719a91.0
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 22:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796623534; x=1797228334; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1N1NQAt0sa8jV8f694uoKMtbKYFudrvGIl0fouTcBX0=;
 b=YvSS1/E1+fJ6WEVmWWGLmQIXdzc5MHSbL4gFoeZ1kVecIJrBmzR7eS2lPwFnnQM5tV
 WYjOcJD6HSEZyFrrF7s+a+zNq8ah4nU3mUL8PNit0a467wRxs1csWY3IkdAWDs3BeXxb
 tROab390GoFTkKAFz7DxevjhipT+2/Pe5fDuEMwWhMZks1nrpFysHKvmxxdpQvvqbZpR
 TpFtXuIqgs7OCIPPwWZ+yVYIORkgwxC4zJu8P/0JvcpK2pxAsXDvdpf2o4S98pUroyfx
 bFOBHj+swunFMBhUkylBrX4ownWKn552RCVsc7NzjwPXwSEg6vUDHIJpLz466j3Vsx2R
 f92Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796623534; x=1797228334;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1N1NQAt0sa8jV8f694uoKMtbKYFudrvGIl0fouTcBX0=;
 b=cdr2iPEetN9gFZa0vdisIJEb+xxjo4e+tNhPBggwt3sjJfRn3NLM9If6kVokjRnYFp
 /VZwgWfU2WKJJyULoOXkXwfgje3Lcv8bnOqemDCSKYVaQYo4MUfbFS5XojHXz7LGXkpA
 54B9SUIkVfeInO7b1UdvoQPYQJB1Mi5j0kevVL1j71qUFHWEWpqzJTrVVGcHhID0ffa9
 GSxUrFDRsw/OXajR6iNl7szWWnL4fuqkTPUYq9j0Hogx3jsoja4STjofwSkmg2Fi2nNC
 9oSV6ySp2jqSZbc2wirAXsmr8VuuBsyvhrcXQAmUeUeE/a28iCJDQ1NmSeb0qYDFSJrk
 mnGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFPD11poEG5N8Xp+jabJcBuGhuhZPyTerSqkYli3lqQX6mDWWJBuADq/RCPdaw9Okc7/yfl9wlx2gaMQ9H74PU=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGOM+PYwO3vsjgbXGrP/A7wT0WOjmCnVXdU7p+twG6RzGQ/sEf7
 aSOc0l4fc9W0Big7h3hzg60ee7O+45jdPSE0H/kRmg3y612maFx9gn9D
X-Gm-Gg: AZFdTZctfdkLdgbDwudTcdto2a3BZAFY9bQLGQAAgrIYWzGS7fpNunX3a3U87a7OLk+
 0Tux1NYsvrIdoNiTfPQo3KU66oPgIJaZBrgw6oyB93P/hFhSI8kL+ZmCmqp48L/XyN4MLJJaKHa
 K1Z9tKcblOE2OsSvSjti1pxQ2O4u98afYJKT8BNVSwVcxtyCX7AHh0A+MCPEeMhKhRFtduy9NQ5
 kkkfja5sbuWcwb7tUaQxHxURdWV4xmVqntXWN6nRVxrtBwQpgbKknw98+QoWDAKb4e8ythOfIVb
 fzCp2wVdn/cY4ise3kHzJTXBbu09RWNwonRHXan+Jazj6O3ItCGV0dk3+wqLp4ZQJYO2D1tVa6h
 zcigpbTsz8seaU/d/8fhgaNwp0qe0tI2d1GLZogCH4Oh6O7f3T+3ihwaWTYe2nwdEFU2YyoHyvI
 DIiE6SoLTZ0DtjJyZXf3uB1DcTxCqY00x5I35ojU4xh99xaetAKbfBLkUh8noaJmEe/21UOZUNo
 4hccp8DLh5+rPz5z4sAMo9HNI7NEwRH2QCA5rbTxMk8fpPN7py/rCPvd/WnDE17xNnFMnUnloP6
 dDxdllUORAatwCnExA7adD4pI3Cwh4PxQ0u7TD/3T1EE9OC+l4gHuSTGjzB5fw==
X-Received: by 2002:a17:90b:58c6:b0:3b4:12a9:2dc with SMTP id
 98e67ed59e1d1-3b5e0537a88mr8374185a91.8.1796623533521; 
 Sun, 06 Dec 2026 22:05:33 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21e1::1133? ([2620:10d:c090:400::5:2e46])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168f6d43sm6196511a91.4.2026.12.06.22.05.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 06 Dec 2026 22:05:33 -0800 (PST)
Message-ID: <49123dd6-86b4-4e3b-a9c5-47d462f49954@gmail.com>
Date: Sun, 6 Dec 2026 22:05:31 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 0/6] e1000e: add XDP support
To: Matteo Croce <technoboy85@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Nemo D'ACREMONT <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
References: <20261204204400.87468-1-technoboy85@gmail.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 12:43 PM, Matteo Croce wrote:
> This series adds XDP support to the e1000e driver, with multi-buffer
> frames, XDP_TX, XDP_REDIRECT and .ndo_xdp_xmit.
> 
> As suggested in the v4 review, the Rx path is reworked first: the three
> Rx routines, and the clean_rx and alloc_rx_buf function pointers, are
> replaced by a single routine using the libeth helpers, and XDP is built
> on top of it:
> 
> - patch 1 processes Tx completions from NAPI also in MSI-X mode (82574),
>    as page_pool buffers can't be returned from hard interrupt context;
> - patch 2 disables NAPI in e1000e_down(), as a page_pool tied to a NAPI
>    instance can only be destroyed while the NAPI is disabled;
> - patch 3 removes the packet split Rx routine;
> - patch 4 replaces the two remaining Rx routines with a single one:
>    buffers are allocated from a libeth page_pool and assembled into an
>    xdp_buff, which can span multiple descriptors, then converted into an
>    skb;
> - patch 5 adds XDP support, including XDP_TX and XDP_REDIRECT, for both
>    single and multi-buffer frames;
> - patch 6 adds .ndo_xdp_xmit, so that the device can be a redirect
>    target, with or without a program attached.
> 
> The hardware only supports power of two Rx buffer sizes, so it is always
> programmed for 2 KB buffers, and frames bigger than that span multiple
> descriptors. With the standard MTU, long packet reception is disabled
> and frames never exceed a VLAN tagged frame, so the buffers are
> allocated just big enough for it, two per 4 KB page.
> 
> The device has a single Tx queue, shared with the regular transmit path,
> so XDP_TX and .ndo_xdp_xmit place the frames on it with the Tx queue lock
> held. The libeth_xdp Tx helpers assume dedicated XDP queues, e.g. a frame
> can be split across bulk flushes, so like ice the Tx side is handled by
> the driver.
> 
> Attaching or removing a program resets the device, as the Rx buffers
> are reallocated with the XDP headroom. Programs without frags support
> are rejected when the MTU allows jumbo frames, and the MTU can't be
> raised above 1500 while one is attached.
> 
> User visible changes: the copybreak module parameter and the
> rx_header_split ethtool statistic are removed, as the copy and the
> header split Rx paths they refer to are gone.
> 
> Tested in QEMU, with three emulated 82574L devices connected to the same
> hub, one of them moved into a network namespace as the remote end:
> - drivers/net/xdp.py selftest: 21 of 27 tests pass, the other 6 are the
>    qstats ones, as e1000e doesn't report queue stats; same result with
>    MSI-X and with legacy interrupts;
> - UDP frames reflected with XDP_TX, with a redirect to the same device
>    and with a redirect to another e1000e without a program attached:
>    250 single buffer frames of 18 to 1472 bytes and 450 multi-buffer
>    frames of up to 8972 bytes in each mode, none lost or corrupted;
> - 60 seconds of bidirectional TCP traffic (8.95 GB) while about 180k
>    frames were reflected onto the same Tx rings with XDP_TX and redirect,
>    with 17 reconfigurations in the meantime (ring sizes, MTU, program,
>    link down and up): no corrupted frame, and the device works normally
>    afterwards;
> - no page_pool left with in-flight pages after the interfaces go down;
> - the same on a kernel with KASAN, lockdep, DMA API debugging, kmemleak
>    and a strict IOMMU, without any warning or leak report.
> The other driver selftests give the same results with and without this
> series. ping.py's native XDP tests fail, as they ping right after
> attaching the program, while the link is still down after the device
> reset; without this series one of them is skipped, the other fails.
> 
> Tested on an Intel 82574L (PCIe x1), connected at 1 Gbps through a
> switch to a Realtek RTL8111, which generates the traffic with pktgen.
> The RTL8111 can't send more than about 0.53 Mpps of 64 byte frames,
> below the 82574L line rate, and the 82574L handles all of them in every
> mode, so this is the load of the CPU handling its interrupts at that
> rate, with generic XDP before the series and native XDP after it:
> 
>                       before    after
>    no program           53%      51%
>    XDP_DROP             19%     4.5%
>    XDP_PASS             58%      54%
>    XDP_TX               28%     8.5%
>    XDP_REDIRECT         28%      11%
> 
> XDP_REDIRECT sends the frames back on the same device, as there is no
> other e1000e. TCP throughput is 941 Mbit/s in both directions, with and
> without the series, and with and without a program attached. The
> XDP_TX and redirect tests done in QEMU pass also on hardware, with
> MSI-X, MSI and legacy interrupts, and with the link at 100 Mbps. The
> device keeps working after 12 reconfigurations under 0.15 Mpps of
> XDP_TX and redirect traffic, without leaving page_pool pages in flight.
> 
> v4: https://lore.kernel.org/all/20260323182823.5813-1-teknoraver@meta.com/
> 
> v5:
> - rework the Rx path to use libeth with a single Rx routine, and add
>    multi-buffer support (Maciej)
> - take the Tx queue lock for XDP_TX, as the ring is shared with the
>    regular transmit path (Aleksandr)
> - don't put the program reference on ndo_bpf failure, it's done by the
>    core (Aleksandr), the interface is now reset with down/up which can't
>    fail
> - .ndo_xdp_xmit still stops at the first frame which doesn't fit: the
>    caller frees the remaining ones and reports them as dropped with the
>    xdp_devmap_xmit tracepoint, so they are not lost silently (Aleksandr)
> - clean the Tx ring from NAPI also in MSI-X mode, freeing XDP buffers
>    from the hard interrupt handler was not allowed
> - fix the cover letter, this series is not about AF_XDP (Maciej)
> v4: bugfixes
> v3: removed a leftover file.
> v2: added a missing 'select PAGE_POOL' which triggered a build failure
> with some configurations.
> 
> Matteo Croce (6):
>    e1000e: clean the Tx ring from NAPI in MSI-X mode
>    e1000e: disable NAPI when bringing the interface down
>    e1000e: remove packet split Rx
>    e1000e: use libeth for Rx buffer management
>    e1000e: add XDP support
>    e1000e: add .ndo_xdp_xmit support
> 
>   .../device_drivers/ethernet/intel/e1000e.rst  |   15 -
>   drivers/net/ethernet/intel/Kconfig            |    1 +
>   drivers/net/ethernet/intel/e1000e/e1000.h     |   66 +-
>   drivers/net/ethernet/intel/e1000e/ethtool.c   |    1 -
>   drivers/net/ethernet/intel/e1000e/netdev.c    | 1853 +++++++----------
>   drivers/net/ethernet/intel/e1000e/param.c     |    6 -
>   6 files changed, 792 insertions(+), 1150 deletions(-)
> 
> 
> base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d

It may just be me but somehow I do not see patch-5 in the series.
