Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3FF606A338
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 00:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=M2NLGxxK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgKQUVJ2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5066D403F6;
	Tue, 22 Dec 2026 00:46:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hMp8oEzgtf1L; Tue, 22 Dec 2026 00:46:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 51A30404F8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797900403;
	b=IDqTjnfK3y5TJUeJ3rcAAhDWVVgedDgPDOTmQEdhwqgyECFIv7UYODmVQxe3gTcgyPIt
	 vQ0BBlZNsnVOuZ8HiYB7Tw//g6tAk/3/SadEd0Lxq095ZPWTIHfHcIXJlsSaE9sIeBU3R
	 mDI+BmZ4FazzqxHdJtrKCUKoWk+LOekZttvtkteQ1uLrtxBc2YcIaKOkX70JKhrfL/O7e
	 AYABWJEKDaAiVUT+TwSQmgPHFcumZgB4G6cysi62Dlbr15U3Mq0osdGNv9rCN3rfKPkCX
	 LFOioga1pSkbQYiIVUwdDKWsSuJCYV7Lb3A6bJYzFpmyfjkSjtu8Js4sNkOROqr5UNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797900403;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8WhcMAHo3xa7lt24w5jZ20KbBlXxrNRFwx+5Z42F/3c=;
	b=EsvRD3AqB+WajVqw9rAL6NnfMvSAQcjU+/wgk6niak/nhW/zHMVQIWcxJVGyob4QPVT3
	 1cXsvMiHy0KeeF7LIrkkIJSMiXbfwOXpV8SBgBaNJuBthR0O5sx1uPXtV/cXlWd79DoCW
	 gIcU6p9gDDb0yapoBc7z0jQqlkVSKze3ec37QLClJjvovl0DF/CVQd8/zKGNogKKlSaRt
	 tz0DCS+pRXDALTfW1AOmydN48rwj9c8dvLPjir8fIIQOzFHZCpaCVm1BlT/xwyWKFPahe
	 YsrAP0E1XrLvJTOF/s/ZqFiEG6oGlIe3hf0NHt+kBkozbcfkZkW7Cfi27TkY5YkmNng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797900403;
	bh=8WhcMAHo3xa7lt24w5jZ20KbBlXxrNRFwx+5Z42F/3c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M2NLGxxKz7ye2RM7GVNyW0IxDSnBSKn4UAz/rw+DBwAl01vqQIVK+V4exW69581l9
	 w/nJyO/lsuI6ATfqjOr43EYA+6MTz0oyMwR6rH6yhxm0xelkD7crFtzeiGjQjUopH0
	 Xl/DPhZgtby80gLNz16DogNTcRE9fFMC6Q8etrSseDREQhvRLHe+3HDyJI5Hz9nHzd
	 aWWC9EHLJpWJazch5FO3eOX+ocO3aPu5yq3cvUwWv4bYkvT6EMgtxt9aEXBCezppG3
	 ghwJdsvN6dvwdCAw3VKtLFGEIqOznUFTOjCnEULeKTlu6E7/tKxczZh27cEIgzpqpP
	 XpZCcPFV7GZFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51A30404F8;
	Tue, 22 Dec 2026 00:46:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1DA00D3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 00:46:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0F4B1605ED
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 00:46:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oI6hrY8x5V-g for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 00:46:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C8B23605EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=UgKQUVJ2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C8B23605EA
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 00:46:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9B94C600F0;
 Tue, 22 Dec 2026 00:46:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 593BE1F000D9;
 Tue, 22 Dec 2026 00:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797900398;
 bh=8WhcMAHo3xa7lt24w5jZ20KbBlXxrNRFwx+5Z42F/3c=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=UgKQUVJ2wZpv/Wv4oMEEFmoNGtPA7G0/zt7R5zBhm3Z+vDQvCyqXCBLwFmGzBWc3+
 iSfx2d1kuIa+K/qtRq5+Rf5jIyggXQRJVmQHgS6cp0ZRWnpVR+aw0K8NqoZNrgccyE
 K+VrMF4+HJvH7sdG+3IhLMimubJCCyJJfJADNr9Hh9TxUYX9hgTgKAnUfEt4/8wjuh
 h0I+DxIJbj+7MAjsYoLO+/6316Zt5Z4J9auQr4mS6uC84HtHmZ5Ome0QumtxjIC60e
 EzBteUZ+ABcPFNzrTO8L/LLEFrV2FE7Z0jwohgQsO717LJU2kklqKH51GWexLPQn+T
 drwTctgo9o+tA==
Subject: Re: [PATCH net v3] xsk: use pinned UMEM pages for zero-copy Rx frags
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
 willemb@google.com, anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
 jacob.e.keller@intel.com, andrew+netdev@lunn.ch, netdev@vger.kernel.org,
 bpf@vger.kernel.org, sdf@fomichev.me, horms@kernel.org, ast@kernel.org,
 tirthendu.sarkar@intel.com, aleksander.lobakin@intel.com,
 intel-wired-lan@lists.osuosl.org
Date: Tue, 22 Dec 2026 00:46:36 +0000
Message-ID: <179790039688.3133.14912379421227096190@kernel.org>
In-Reply-To: <20261218094350.962097-1-bjorn@kernel.org>
References: <20261218094350.962097-1-bjorn@kernel.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] New trigger for mid-frame splitting on pools without multi-
  buffer.
- [Low] Doc fix only half done: the patch updates the kernel-doc of
  libeth_xsk_buff_add_frag() in drivers/net/ethernet/intel/libeth/xsk.c…

--

xsk: use pinned UMEM pages for zero-copy Rx frags

This commit changes xsk_buff_add_frag() to look up the frag page in
umem->pgs[] instead of passing the UMEM vmap() address to
virt_to_netmem(). A new helper, xsk_frag_mapped(), requires lowmem pages
and adjacent linear-map addresses when a frag spans two pages.
Multi-buffer zero-copy binds with highmem UMEMs are now refused, and the
fill path checks page crossings for multi-buffer pools.

> diff --git a/drivers/net/ethernet/intel/libeth/xsk.c b/drivers/net/ethernet/intel/libeth/xsk.c
> index 4882951d5c9c4..1cb5bddbc252c 100644
> --- a/drivers/net/ethernet/intel/libeth/xsk.c
> +++ b/drivers/net/ethernet/intel/libeth/xsk.c
> @@ -47,8 +47,8 @@ EXPORT_SYMBOL_GPL(libeth_xsk_buff_free_slow);
>   * External helper used by libeth_xsk_process_buff(), do not call directly.
>   * Frees both main and frag buffers on error.
>   *
> - * Return: main buffer with attached frag on success, %NULL on error (no space
> - * for a new frag).
> + * Return: main buffer with attached frag on success, %NULL if the frag could
> + * not be added.
>   */

[Severity: Low]
This isn't a bug, but should the kernel-doc of the only caller,
libeth_xsk_process_buff() in include/net/libeth/xsk.h, be updated as well?
It still says:

 * Return: head XSk buffer on success or if the descriptor must be skipped
 * (empty), %NULL if there is no space for a new frag.

libeth_xsk_process_buff() returns the result of libeth_xsk_buff_add_frag()
unchanged. With the new xsk_frag_mapped() check in xsk_buff_add_frag(),
a %NULL return can now mean more than a full frag array, so the two
comments disagree.

>  struct libeth_xdp_buff *libeth_xsk_buff_add_frag(struct libeth_xdp_buff *head,
>  						 struct libeth_xdp_buff *xdp)
> diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
> index 4026d6eaa72f1..ff7f96dcf875c 100644
> --- a/include/net/xdp_sock_drv.h
> +++ b/include/net/xdp_sock_drv.h

[ ... ]

>  static inline bool xsk_buff_add_frag(struct xdp_buff *head,
>  				     struct xdp_buff *xdp)
>  {

[ ... ]

> -	if (!__xdp_buff_add_frag(head, virt_to_netmem(data),
> +	/* data points into the UMEM vmap(). Pools without multi-buffer skip
> +	 * the fill check, but still get oversized frames as chains.
> +	 */
> +	addr = data - pool->addrs;
> +	if (unlikely(!(pool->umem->flags & XDP_UMEM_SG_FLAG)) &&
> +	    !xsk_frag_mapped(pool, addr))
> +		return false;

[Severity: Medium]
What happens to the rest of the wire frame when this new check fails on
a pool without XDP_UMEM_SG_FLAG?

Neither caller drops the remaining descriptors up to EOP. In
ice_clean_rx_irq_zc():

		} else if (!xsk_buff_add_frag(first, xdp)) {
			xsk_buff_free(first);
			xsk_buff_free(xdp);
			first = NULL;
		}

On the next descriptor of the same frame, the !first branch makes it a
new head. i40e_clean_rx_irq_zc() says the same thing directly:

			 * pool list. Remaining buffers of this packet, if any,
			 * will be processed as a new packet.

So the tail of an oversized frame, whose bytes the remote sender
controls, runs through the XDP program at EOP as a separate packet. It
can then reach the stack through XDP_PASS via xdp_build_skb_from_zc(),
or be redirected to the socket. The inner L2/L3 headers in that tail
never went through the filtering that the outer frame did.

The split-on-failure handling predates this patch, since it was added for
duplicate fill entries. This patch adds a new failure reason that wire
traffic can hit once local conditions hold.

On 32-bit HIGHMEM, xp_umem_has_highmem() is only checked for mbuf binds
in xp_assign_dev(). A non-SG zero-copy pool with highmem UMEM pages would
therefore fail every frag in xsk_frag_mapped():

	if (PageHighMem(pgs[0]))
		return false;

On 64-bit, fill entries still have to pass
xp_addr_crosses_non_contig_pg(). The failure then needs pages that are
DMA-contiguous but not adjacent in the linear map, for example with an
IOMMU. The old code happened to work in that case on x86-64.

The commit message says "In other pools, a failing frag splits the
frame, as with too many frags." Would it be safer to drop the remaining
descriptors through EOP here, rather than start a new packet in the
middle of a frame?

>  
> +	page = pool->umem->pgs[addr >> PAGE_SHIFT];
> +	if (!__xdp_buff_add_frag(head, page_to_netmem(page),
>  				 offset_in_page(data), xdp->data_end - data,
>  				 xdp->frame_sz, false))
>  		return false;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218094350.962097-1-bjorn%40kernel.org
