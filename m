Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99553606A329
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 22:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cert4ow/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQRz95Qu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 74F9C40BD3;
	Wed,  9 Dec 2026 22:30:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C6ihU9ZjDhaf; Wed,  9 Dec 2026 22:30:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8158640BD4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796855418;
	b=WlXPyNcAhRk8tbPglafuRPi1LfndHNN2R5YECjgUcEsFZsAfczaws6lOXBlnm5t98Jwo
	 OLY0E0amcD2fnyS48Zqq3nv9+V4Rh8w4B3DHx7BnHErmcbJbWVBGXnVQI74PeZ59hp3KW
	 obU6u4VOD8TwfAWQcP+jMAzBKPIViSdgJOJeBygNQPTFuqMtDkcv+NBCzCJAugYoqa/fN
	 xFhpRZB9ADKSlxt8ieOi5/GQuJEt11Cr3ZtZLtp1aKJqRgyKI/SRA+zIgL86oh85Xo98g
	 ZNPtrzg3dGyemO30jbcLsGFH8KV2/7O5IldxwJvk5C1jbJrOgPXoAybSOm3ojwEiTvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796855418;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ty1cUJrFyDmZTJf2yjjakmXFdNinp6z8OVaUCpfg2mU=;
	b=IZmD0AtE+i9bFAJzY1JYDwBfGpY5vkqvkTncDRWQc5rvJ1UdAh4PugxJLNBcnYTEKXk5
	 iZ52/8kAzFp8/veHbdkE64d6vt8hqckTuwoElL2EeEMkUHG4v3/hO1rKMYTPUE8Dk2256
	 MxG7ioAgOWqprbTskkvhbOVNy058RzpzNcwBcR8e5e2oDzswZjrR27BIC10PSXrvlpQAT
	 4lfr1ek1iRPpJJVq/kv8x6osDFu8wjZ05mzAdQAxIaQ5C5N926E2inElb6UL2383Wng22
	 IzkiJFe7F69h+kBzxGe9u4x8NKj8VjMKLxKXrzmQ2kjSJ0O4NIq5R/bBab/eUvHULvw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796855418;
	bh=Ty1cUJrFyDmZTJf2yjjakmXFdNinp6z8OVaUCpfg2mU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cert4ow/N9jVkT4w/s5cHi7x//j74cBs/UxnuwXeI0Qh4U0gTqjg9jVEsWoBVSh9c
	 Jfx6mKOPg90unrPJhYwEIK3TZeSzVrJPHX5iOYoTD9gbGjeTlF3mfJdX168Kuuu9vZ
	 Sw3gVwEcMNykzjJha9smAwM5oG4jiLHOanNp4COa2GqUlIubGA6VLk7XDYnM5t+Ftx
	 gPWz++uniTu9wLSoPafokThcmNaAesOa21CEGn6H92ONfZMhFSYrI0/A+tG2QB6gb5
	 RyqiufxvqY3k7KgqXIsQ7kLl5sRKNINQX72hv8qbK4vfax2n7qnFIsVTpJxOVfFOhw
	 MMICf9cMtPz9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8158640BD4;
	Wed,  9 Dec 2026 22:30:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BFBA47A
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 22:30:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 31EC760884
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 22:30:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iUAKKz_gTqBX for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 22:30:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5723860684
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=fQRz95Qu
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5723860684
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 22:30:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C176560F4E;
 Wed,  9 Dec 2026 22:30:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 844D51F00936;
 Wed,  9 Dec 2026 22:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796855412;
 bh=Ty1cUJrFyDmZTJf2yjjakmXFdNinp6z8OVaUCpfg2mU=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=fQRz95Qu/+nkkhPcTMxj8sfNryRC1RfXrkxrVfs7M10ZFHwsaVocIlQ2eRJ4kHwuy
 qAodTRfP3+fH1Qp7XyHsL6gx4JDglolDckGdP1nPEpwQy4VsdVK+e11HLfxRBWaMQU
 N2Sm5FXYwxzXOmCFjMBYTAPde3MhJJ1sIknS/guxTsfdJIcd0ZlVS8c0NxmD3VW2oa
 YwYd/yzHC7oOiZpDXVoYA55vs8bl2Z95/KLw/ShuxOPApxNpRqC3K6R8wXrFGq+dTQ
 fVc+bvoDyqQJo05e9Fli2UUQ8naGH/gUzUaUXG/rqPMHvdXfwW/+qnaVNNgaj+SCKp
 ngJSLs7UbGlkQ==
Subject: Re: [PATCH net v6 4/4] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch, 
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, horms@kernel.org,
 sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com, michal.swiatkowski@linux.intel.com,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de, michal.kubiak@intel.com,
 dtatulea@nvidia.com
Date: Wed, 09 Dec 2026 22:30:10 +0000
Message-ID: <179685541005.3148.1714060539827476595@kernel.org>
In-Reply-To: <20261209065904.1420738-5-bjorn@kernel.org>
References: <20261209065904.1420738-5-bjorn@kernel.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch makes every XSk buffer resolve
  xdp_get_shared_info_from_buff() to one skb_shared_info per pool…

--

xsk: Keep the shared info of zero-copy buffers in kernel memory

The skb_shared_info of zero-copy XSk buffers used to live in the UMEM
tailroom, which userspace can write. This commit moves it into a single
sinfo embedded in the xsk_buff_pool. Every XSk buffer now carries a new
XDP_FLAGS_SINFO_EXT flag, and for those buffers
xdp_get_shared_info_from_buff() returns rxq->ext_sinfo.

> diff --git a/include/net/xdp.h b/include/net/xdp.h
> index 07231adfb5f82..d0269a995b16e 100644
> --- a/include/net/xdp.h
> +++ b/include/net/xdp.h

[ ... ]

> @@ -81,6 +85,12 @@ enum xdp_buff_flags {
>  	 * XDP program is not attached.
>  	 */
>  	XDP_FLAGS_FRAGS_UNREADABLE	= BIT(2),
> +	/* The shared info lives in &xdp_rxq_info.ext_sinfo, not at the end of
> +	 * the frame, as userspace may write the frame. The pool builds one
> +	 * such buffer at a time, so a consumer that uses the shared info
> +	 * later must copy what it needs.
> +	 */
> +	XDP_FLAGS_SINFO_EXT		= BIT(3),
>  };
>  
>  struct xdp_buff {
> @@ -189,6 +199,9 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned char *hard_start,
>  static inline struct skb_shared_info *
>  xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
>  {
> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
> +		return READ_ONCE(xdp->rxq)->ext_sinfo;
> +
>  	return (struct skb_shared_info *)xdp_data_hard_end(xdp);
>  }

[Severity: Medium]
Does the "one multi-buffer packet at a time" premise hold for libeth XSk
XDP_TX? In one path a head buffer seems to keep XDP_FLAGS_HAS_FRAGS after
its packet is done. It is then freed later, while the pool is building a
different packet.

In libeth_xsk_tx_queue_bulk(), only the !xdp exit clears the frags flag
on the head:

include/net/libeth/xsk.h:libeth_xsk_tx_queue_bulk() {
    ...
		if (!xdp) {
			...
			xdp_buff_clear_frags_flag(&head->base);
			break;
		}

		if (unlikely(bq->count == LIBETH_XDP_TX_BULK) &&
		    unlikely(!flush_bulk(bq, LIBETH_XDP_TX_XSK))) {
			ret = false;
			break;
		}
    ...
}

If the XDPSQ fills up partway through a frame, the flush-failure exit
leaves HAS_FRAGS set on the head. At that point the head is either still
in the bulk or already on the XDPSQ ring from an earlier partial flush.
A partial flush is possible because __libeth_xdp_tx_flush_bulk() returns
true as long as anything was sent.

That head is freed later in one of two ways:

- libeth_xsk_tx_return_bulk(), when idpf_xsk_finalize_rx() flushes with
  LIBETH_XDP_TX_DROP.
- Its LIBETH_SQE_XSK_TX completion, through
  idpf_xsk_tx_prep()->idpf_xsksq_complete() or the XDPSQ timer.

Both end in libeth_xsk_buff_free_slow()->xsk_buff_free(), which does:

include/net/xdp_sock_drv.h:xsk_buff_free() {
    ...
	if (likely(!xdp_buff_has_frags(xdp)))
		goto out;
    ...
	xdp_get_shared_info_from_buff(xdp)->nr_frags = 0;
    ...
}

Before this patch, that write landed in the stale head's own tailroom.
With XDP_FLAGS_SINFO_EXT it now lands in pool->sinfo.

In idpf_xsk_clean_rx(), idpf_xsk_finalize_rx() can run while xdp (later
stored as rxq->xsk) is a partial multi-buffer packet whose state is in
pool->sinfo. Would this zero that packet's nr_frags and leave
xdp_frags_size and xdp_frags_truesize unchanged?

If so, the next __xdp_buff_add_frag() on that head sees HAS_FRAGS with
nr_frags == 0. It overwrites frags[0] and keeps adding to the old
xdp_frags_size.

On XDP_PASS, xdp_copy_frags_from_zc() copies only nr_frags frags but
passes xinfo->xdp_frags_size to xdp_update_skb_frags_info(). The skb's
len and data_len would then claim more bytes than its frags hold.

The new comment says "a consumer that uses the shared info later must
copy what it needs". A deferred xsk_buff_free() is such a later consumer,
and it writes to the shared info. The earlier patch in this series,
"libeth: xsk: Count each XDP_TX buffer on its own", appears to change
only the stats accounting.

The same path was already broken before this patch. The stale head's
xsk_buff_free() also releases whatever is on pool->xskb_list, including
the frags of the in-progress packet. This patch adds the cross-packet
nr_frags corruption on top of that.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209065904.1420738-1-bjorn%40kernel.org
