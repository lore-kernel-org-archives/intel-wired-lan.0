Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A998D606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 16:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=p9K6rhSn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfwWpieF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 779E340562;
	Tue,  1 Dec 2026 16:01:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hRdUFSSfO5IM; Tue,  1 Dec 2026 16:01:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E5FA840434
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796140875;
	b=UR0xKMEBUTC2uckGWayYa4uuxSDkf4Ej02CNx7/N3h1xD/8Rf5FrYVwr9fAemmcDR9EZ
	 DsMPExGbgkW2TJAM/KTjLpzbpPUUSQedbq9NvLpdir0/36Qy26CJRTHyPHALMiauKw0N4
	 5SUwfId+MJ9zfKovEU0WvuARb6HJKpuMW4XxXfh3Gnp5BiqZbnPM3Bpov/FjxtVZO5DZk
	 x9Zn2GsBuVAAuzm5CKKOCGpmtR2kpm42OXgc3PK/NeacxpKb4bQtPIuI99w2Sn9FrfENQ
	 sKjrYoALn2xCgUGVcyUdJaPxAslCr57oIHTwwkVgNu6Qbg2Ah65Nsl6qXm7nv8XHDBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796140875;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=h0s7CYnO1nNOZMWWDMxYC9vyT/oa44FjfhQ+dvMLHbQ=;
	b=KwgJ2lZL4QTWE5Tg5P8INlqODwneOlwEgVCSmmslJh/KHSbmtQozgBTePdUnuTo4ORg2
	 wB1MqEXvWZg6Ube3vfRaDCp8ATcJLkaJp4loEYq+DOiHs+vOJzoUkZK32eU4xyQ5MuHVj
	 eoN+HF1RA6+eCTpEE7rZa6cQyy36hKseSWbB8XO6NOVd0ak+J0vtfHdbShDL0X6ko7gQU
	 fbN6zOh6PIQRKZ+1xLHEi5Lujs/1yN29GU8pVbQ2SCfrBpg6eL/qYjJj66BvjEUvTUNRt
	 Nd4paw4U1Y0Txyg/pvIoFq7wDCqyz6A8YipdkT018l4lpuZii0vM1CrMz5vrtC3iYNw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfwWpieF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796140874;
	bh=h0s7CYnO1nNOZMWWDMxYC9vyT/oa44FjfhQ+dvMLHbQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p9K6rhSnOIKUpYtJmd9Uk2sXlpH5Y6LFk+gra3ri8bni8xMqc1YHyGIHPN9xy2+5a
	 aGXOS6sxrR5aIM+o/Ir2KitnkROF6lj/V81621kdfgtg0UKMnyTQsv0HhtlidDmqFF
	 wuZjjM6fKsCImYkrcLhzeylopnkTo9uogQ5H9oCp8xWb8fkpdSO6oOCbCB1byPD/nm
	 pHW0dF1P8sC0Op48X4FDc7NStFrm85zBnYYWlByBm8xMfQBskHsdk2Wgh6aBxXfPcd
	 S+DN6D9+qKDH4bcBYO+wNmDkjMNm7QJTOkOsuLpfczmkXUUb2ucTLMynqxxX0PbZYM
	 MmI/kIggUNWeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E5FA840434;
	Tue,  1 Dec 2026 16:01:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A707449E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 16:01:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 89FFB40434
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 16:01:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NfR5cI8r5TRk for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 16:01:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DCD554040E
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=BfwWpieF
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DCD554040E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 16:01:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6505F447A5;
 Tue,  1 Dec 2026 16:01:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B88AB1F00897;
 Tue,  1 Dec 2026 16:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796140871;
 bh=h0s7CYnO1nNOZMWWDMxYC9vyT/oa44FjfhQ+dvMLHbQ=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=BfwWpieF0f8w8SLb8iRpz5meqXEXimzmlh1fcSKTh/xSKpUwbnIhsj0JiPOxOB6rd
 Do4GtRuEkrwUiP6Tabrm3HuUAKOOYStKl2Hz8I51XBmqsa6dMyeRIeuEdZWuYtKaEV
 EnW+iYm/DFxJEHT3bQPMd82FLCwXDYHN8ktW6/6FOI8Z51yEs2J797IP37NAWlP5ms
 MQUoO4DhhQuGPZLBiWlZh1NYOzAgHG1ZTFl9H8/3ynWdTrg22Ol5kcmci4reiaarq4
 hYDovvsvwNm2ZPvbWLSIo84+k1oLtw22cwjh44NMExSXBsOSwH8pZneLm1pxwDi+Tp
 DdVdDHDiIDQ7g==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com
Subject: Re: [PATCH net v2 4/4] xsk: Keep the shared info of zero-copy
 buffers in kernel memory
In-Reply-To: <179612875904.3146.8079683295083998736@kernel.org>
References: <20261130123737.125432-5-bjorn@kernel.org>
 <179612875904.3146.8079683295083998736@kernel.org>
Date: Tue, 01 Dec 2026 17:01:08 +0100
Message-ID: <87y0a9ng6z.fsf@all.your.base.are.belong.to.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netdev-bot+sashiko@kernel.org writes:

> [Severity: Low]
> The message names only the libeth prerequisite. Does this patch also
> depend on two other commits from the same series?

Yes. A backport of this patch needs patches 1 to 3 of this series, which
stop libeth and the skb builders from relying on the shared info at the
end of the frame.

> [Severity: Medium]
> With XDP_FLAGS_SINFO_EXT set, bpf_xdp_adjust_tail() can now grow
> data_end up to data_hard_start + frame_sz. xsk_rcv_check() in
> net/xdp/xsk.c was not updated. Does it still agree with this new bound?

The larger tail only lets a packet that still fits in its own chunk
reach xsk_rcv_check(), which drops it and counts rx_dropped, as for any
packet longer than the socket's frame size. Nothing reads or writes
outside the chunk, and bpf_xdp_adjust_head() could already reach the
same check. Changing the frame size limit would change what userspace
sees, so I'd rather not do that in a net fix.

> [Severity: Critical]
> This is a pre-existing issue and was not introduced by this patch, but
> it is in the class of bug this patch closes. dpaa2 stores a kernel
> pointer inside the UMEM chunk, which userspace can write.

Agreed, that is real and separate from this series. I'll report it to
the dpaa2 maintainer.
