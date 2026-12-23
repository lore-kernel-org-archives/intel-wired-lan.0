Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21795606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 19:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=lF+i1PA4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ua2aaSlx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ECE0940B77;
	Wed, 23 Dec 2026 19:45:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MqZIRadxIzpj; Wed, 23 Dec 2026 19:45:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0BC0A40B7B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798055157;
	b=UI0mKi9wSsKYp4iukBK+dWrq7US7+E0+o159+8dR6bT+8hC5BJrcPqScfroMhLhAPo/k
	 B/mCov00y7EggQ5S00wpLF7WwSzO9Cgo+8TqUIUYn66hlZ5rfTXayrYTSj4Fw6PrjAZar
	 HehhE9aVUtKMF+Gn3pgw0rRWkz3E7DY+hwHTND/mM6ViobQDnHT8hbCf7Nag5XsUEZRPn
	 OisEk/ofkta7gcx+N15BIYyzp6MOfVPK2/X8uZ58W4S3qKPiTaNQdsqvY9B41sqpPPXax
	 k3sdMSvQH8BZ9AKqC4t0RMzXRLU9kewo37OTlyxzjgZEQSF81ubzAH/T9Rlf4F0jF9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798055157;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=HaSJuiCGei8ou8Big4vr80HVu1jT4Swx/7t0E6i/0kQ=;
	b=e9RQH/WvPnbbH49YF7K7/x7UZA4GfCiu1TSRiwmGfVQPbaLb5G4kMWQZLGt1+d1DYllZ
	 2z4sTtfKetQCyOgWSNzQR7abs1GY06D7Dgbxu2fEn9pfLRGSx98JaqGtOujUWWIHkW+2P
	 y7XyS+PwtEK9bkVO7hwXsqcVo64VJXb9O0gM5D5PnHn5bo0dTL7+bnAvM4JY0R53Pp/hH
	 uKt0hxp52bitDvz9NTpO/KHK8ngav+ej6Vj0HnjH6wi0slRdUUd13UDmT1gzQPPOfO72x
	 PxwNZUAwjTlQdy4HN0zpIUwA93pa96EAk5A1+rUcEVUv7QuAeWgFrwm0M/f4u6ThQTw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798055157;
	bh=HaSJuiCGei8ou8Big4vr80HVu1jT4Swx/7t0E6i/0kQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lF+i1PA4t+cOZfqPyOmCfUXakuKOzL4hN91j1c0x2sUiLyqTfIRoYnTe24nXYfvBn
	 rcUoy84Idw3PtgK4dHVXrtgDaG5wz/Gwd1SCBENn4G+s4PzbKDcyzPtN09wCkh9ktw
	 HA4PtGc0ltUgZcbf07aUu2D892tyAWrOm8xSKF8gVs3nt+l8qbzgv+/Bv6MsGTjpd4
	 9yHNed7ipCEL50I2DZmnrPaTvY2UNkSOl0dsGKIUO8LSKwzv7d1zadr1JKfTo4f2Re
	 mr37aR4trZVfnZmN4/bODEkNF4DzeP7mKTD/twV42m5KwOoAzY4y4ljUUsiIJoj1fs
	 0QHLQw6j1MTNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0BC0A40B7B;
	Wed, 23 Dec 2026 19:45:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 68A1032D
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 19:45:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 53824403FD
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 19:45:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AGhIRi-OIewP for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 19:45:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 38B9E40149
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Ua2aaSlx
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 38B9E40149
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 19:45:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0688B61B2E;
 Wed, 23 Dec 2026 19:45:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8B21F000D9;
 Wed, 23 Dec 2026 19:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798055151;
 bh=HaSJuiCGei8ou8Big4vr80HVu1jT4Swx/7t0E6i/0kQ=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=Ua2aaSlxQOOloNRjXQAK66ezdgXiyhA6vqHvQZijr8cgdrujfXLpBXNGpqiO9wKMl
 qibnqutsE9NkBx5zDH2mGvmyr8Sm8LEuwwuF+NmQHBr9xqsnkupzv2Go18jqw9v6/s
 AAdhbiuHsKDqmNGWqEPp/K2nLUg7SXlGGQUN5MQQcITcdR2+8gZsG0xEg7eMQW7Lmy
 TX+adI6Gsw8CijtpodmFh8K1/ZsWU7ABntfdTFQqj2N2DjR6ijqLr8ZKJV6OW0BFu9
 QFNicVthcla9bpE6zq1ycfTpyf5YkwMalX/5SI9aEcOwq32tMkVrg4WRYfSbcOOcn6
 A4Vr0EaCPu92g==
Subject: Re: [PATCH net v2] idpf: add read memory barrier when checking Tx
 completion descriptor
From: netdev-bot+sashiko@kernel.org
To: brianvv@google.com
Cc: brianvv.kernel@gmail.com, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 madhu.chittim@intel.com, joshua.a.hay@intel.com, linux-kernel@vger.kernel.org, 
 decot@google.com, boolli@google.com, emil.s.tantilov@intel.com
Date: Wed, 23 Dec 2026 19:45:50 +0000
Message-ID: <179805515025.179043.13007841585041018763@kernel.org>
In-Reply-To: <20261221194522.946791-1-brianvv@google.com>
References: <20261221194522.946791-1-brianvv@google.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

- [Medium] The patch fixes one Tx completion consumer but leaves another
  with the same hazard.

--

idpf: add read memory barrier when checking Tx completion descriptor

This commit adds a dma_rmb() to idpf_tx_clean_complq(), placed right after
the GEN bit check on the Tx completion descriptor. On weakly-ordered
architectures, this stops qid, compl_type and q_head_compl_tag from being
read before the GEN bit.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> index aaa3ed3b744b5..5d43c68e866b8 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> @@ -2247,6 +2247,9 @@ static bool idpf_tx_clean_complq(struct idpf_compl_queue *complq, int budget,
>  		if (idpf_queue_has(GEN_CHK, complq) != gen)
>  			break;
>  
> +		/* Ensure no other fields are read until GEN bit is checked */
> +		dma_rmb();
> +
>  		/* Find necessary info of TX queue to clean buffers */
>  		rel_tx_qid = le16_get_bits(tx_desc->common.qid_comptype_gen,
>  					   IDPF_TXD_COMPLQ_QID_M);

[Severity: Medium]
Does the XDP/XSK send queue completion path need the same fix?

idpf_xdpsq_poll() in drivers/net/ethernet/intel/idpf/xdp.c reads the same
struct idpf_splitq_4b_tx_compl_desc through idpf_xdp_parse_cqe(). There is
no barrier on that path:

drivers/net/ethernet/intel/idpf/xdp.c:idpf_xdp_parse_cqe() {
#ifdef __LIBETH_WORD_ACCESS
	val = *(const u32 *)desc;
#else
	val = ((u32)le16_to_cpu(desc->q_head_compl_tag.q_head) << 16) |
	      le16_to_cpu(desc->qid_comptype_gen);
#endif
	if (!!(val & IDPF_TXD_COMPLQ_GEN_M) != gen)
		return -ENODATA;
	...
	return upper_16_bits(val);
}

On little-endian builds, include/net/libeth/xdp.h defines
__LIBETH_WORD_ACCESS. A single u32 load then gets GEN and q_head from the
same snapshot.

On big-endian builds, the #else branch does two separate 16-bit loads.
Nothing fixes their order: C does not specify which operand of | is
evaluated first, and there is no dma_rmb().

Suppose the device writes the descriptor between the two loads. Could the
GEN check pass on the new qid_comptype_gen while q_head still holds the
value from the previous ring lap?

idpf_xdpsq_poll() turns that q_head into done_frames:

	ret = idpf_xdp_parse_cqe(&cq->comp_4b[ntc], gen);
	if (ret >= 0) {
		done_frames = ret > tx_ntc ? ret - tx_ntc :
					     ret + tx_cnt - tx_ntc;

idpf_xdpsq_complete() then calls libeth_xdp_complete_tx() on that many
tx_buf entries. idpf_xsksq_complete() reports them through
xsk_tx_completed().

If the stale head is too high, XDP buffers the device may still be reading
get freed or reported complete. If it is too low, buffers that were already
sent are never reclaimed. cq->next_to_clean also moves past the descriptor,
so the correct head is never read again.

The IDPF Kconfig entry has no endianness restriction. This branch can
therefore be built on weakly-ordered big-endian targets such as BE
powerpc64 or BE arm64.

In the non-word-access branch, would it work to read qid_comptype_gen
first, check GEN, call dma_rmb(), and only then read q_head?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221194522.946791-1-brianvv%40google.com
