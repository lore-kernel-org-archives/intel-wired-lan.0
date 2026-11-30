Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2A6606A327
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 12:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jYmJfiCK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R91Gtvyp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 17DCE405B6;
	Mon, 30 Nov 2026 12:04:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G3v46dijI4px; Mon, 30 Nov 2026 12:04:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4F1D7405E7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796040277;
	b=eyH3TNWHm7j3vUZt9QlXUMWsIC/shIZSmXTQuZ+rUsAPKQ19kS/yEGpye23SRuiN1Gdd
	 HbZ3m1FpbY8M5YyM52xyaK3/VbBbkmri5otGpg1J4c4YuAktaZBcCr+WM+Yy5ToDnhZqB
	 c+Wm79QyoAJzrKQTu1kEGB/ObRN4pCtncKtHtRvEN5uuqk3tPVyzH3fzGOrdUD8+N8U8u
	 Nn2wB6hDHcRe+m8aVvGmu7GqSgA2Xyo0MOXxXeANbFNl+ftPDJZiHHSt/71caayMEFcEy
	 ZnhPD93puOeVrxfkkCFJ4RBu+5y+ZnC7oFX1f/hOfdseyOEpsvLelLI46NmIybI473w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796040277;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DzbqwW4JXJW3AAdWGxmBbmR4xHld/NFae+5WqSDMoF4=;
	b=e6t6v1NVhH5PbouJb8eiWrRxvBB93If8VqV5TF5JDE/7DbqeM7/OS2ifJO+aQvA2zG93
	 KinJ+gLxqt6nKgc8m0l4dutckd7L6e6pjymetjsVjZ+47G2CZju9XVD1UciA/m6BOleV8
	 Dm6m5JzdVDbM0iOjQzUC/DQp/RgaW2pfIEiYic3bgglscVbxr8IDuczDhyfN96f/lXnex
	 5dyGQ4u4bcniWFbaogSgZjtSop1l5YpQHsNYETAB63AftyEX0PGl3moopnrclOGewTaDs
	 wCCcyNuVU8G/7U6OoYneqEId4Wegb8QYIEjmKpgoaKGZGl6kC7ueEzu8zkmoCob99Hg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796040277;
	bh=DzbqwW4JXJW3AAdWGxmBbmR4xHld/NFae+5WqSDMoF4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jYmJfiCK8X0iTaf4FEDNWs9pcAORyDMxmUb+evy4HHO5F3aRDJRw+mG2+J7fQu1LA
	 EevmcCRpPSq964HlQeyVTKfWUYeqx2VANc3lb+AUqAi4Q+I7kWUWo2A04qKXbnKpr+
	 KILLSFV/7ve9UQyU1N7VdkNd67/jw8R2/1uyVZxoBOMh8+1vHwjHFgy3v7/fMWnoDt
	 FsSj8S1vsjswxec219erUmoggMIo6db0qQ0H4BPORWmN5j9g1G5HHRtUiu3tifLxOf
	 xc7wHuRdRvzAITaV3PABd/WG9qfJTdDgG8GjmaK8DlgvwpEzLc4ZaiAft8Wz0wUKVn
	 3onQyYBJH/8wg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4F1D7405E7;
	Mon, 30 Nov 2026 12:04:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1DFA4712
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 12:04:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 03A32809B0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 12:04:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 80MuAowMmVJe for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 12:04:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 129B880981
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=R91Gtvyp
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 129B880981
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 12:04:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1BB2A437E8;
 Mon, 30 Nov 2026 12:04:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2913D1F0089C;
 Mon, 30 Nov 2026 12:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796040273;
 bh=DzbqwW4JXJW3AAdWGxmBbmR4xHld/NFae+5WqSDMoF4=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=R91Gtvypq+UpGo+AzsFgfRQSfMmfPpmHh+jCEuRkjdXN93YoBRYQKjHkpmvf2PBzL
 Ww+LJ1+BVn6nY1mlCunYFV0eps1KdFGGBIX9DhUIIAnQyZWNe+jw4aUeDehLcOQPQO
 OTtBV2HHecA+zPS391RpazlJg4rnx/m3WiKdf2Ut5zw30eIEdKiVXAE2Ne4OUaweUM
 GALUuRBjpdaDvspahz0U9eAnEb212U77sIoj413EDpNa39SlNLIJSaLD6PyQmZ68DA
 PrTq+wV5xpvjsH/yp2OLHiY+FxAJ7tVusa3MutcFMud7FC1T8eNwmOkusYEoUhWHLS
 Z+oRvIvk2aKuQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, shuah@kernel.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, horms@kernel.org, sdf@fomichev.me,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 larysa.zaremba@intel.com, tushar.vyavahare@intel.com,
 kerneljasonxing@gmail.com, bastien.curutchet@bootlin.com,
 colin.i.king@gmail.com, intel-wired-lan@lists.osuosl.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 2/3] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
In-Reply-To: <179587889144.3135.7516970201926139253@kernel.org>
References: <20261127142131.3527737-3-bjorn@kernel.org>
 <179587889144.3135.7516970201926139253@kernel.org>
Date: Mon, 30 Nov 2026 13:04:30 +0100
Message-ID: <874icy1q5t.fsf@all.your.base.are.belong.to.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
> This isn't a bug, but bpf_xdp_adjust_tail() in net/core/filter.c still has
> this comment above its linear grow check:

[...]

> Should that comment be updated as well?

Yes, will fix.

> [Severity: Critical]
> Can this overflow the skb_shared_info of the skb built by
> xdp_build_skb_from_zc() in net/core/xdp.c?

[...]

> Should truesize be sized from (data_end - data_hard_start) +
> SKB_DATA_ALIGN(sizeof(struct skb_shared_info)), or should the copy be
> bounded some other way?

You're right. It already happens for single-buffer pools, which give the
device the whole chunk (Cl=C3=A9ment reported that case earlier [1]), and
this patch extends it to multi-buffer pools and to tail growth. I'll add
the apatch in front that sizes the skb head from the data, as you
suggest, and gives a head that does not fit a page its own allocation.

[1] https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.co=
m/

> [Severity: High]
> A related question: can the LARGEST_ALIGN(len) copy in
> xdp_build_skb_from_zc() now read past the end of the UMEM chunk?

Ya. The same new patch copies the exact length, for the head and the
fragments. The new patch fixes those.

> [Severity: Low]
> This isn't a bug, but struct xsk_buff_pool documents this section as
> "Members only used in the control path first.". The data path members
> start at the cacheline aligned fq.

[...]

> Would it fit better with the data path members?

I'd keep it next to xskb_list, which tracks the same packet and is also
used on the data path.

> [Severity: Medium]
> Does the shared info flag really stay for virtio_net in zero-copy
> mode?

[...]

> Should xp_alloc() and xsk_buff_set_size() set XDP_FLAGS_SINFO_EXT
> instead of only keeping it? xp_alloc_batch() would need the same
> treatment, since virtio_net allocates through it. Alternatively,
> should buf_to_xdp() clear only XDP_FLAGS_HAS_FRAGS?

Good point. In the next version every buffer gets the flag when the pool
is created, and set again.

> [Severity: Medium]
> Is there a window here where a head already has XDP_FLAGS_SINFO_EXT and
> the new rxq, but rxq->ext_sinfo is still NULL?

[...]

> Would storing rxq->ext_sinfo before publishing rxq on the heads, with
> release/acquire or WRITE_ONCE() ordering, close this window? Requiring a
> quiesced datapath here would also work.

Yup. As the flag is set at creation, xp_set_rxq_info() no longer touches
the flags. I'll fence the stores rxq->ext_sinfo in the next version.
Switching the queue under a running NAPI is older than this series.

pw-bot: cr


Bj=C3=B6rn
