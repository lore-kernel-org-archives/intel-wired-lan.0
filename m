Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EF4606A33F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7blMHtHZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkatrNy2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0099740F83;
	Thu, 17 Dec 2026 10:24:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8wr_LdNbniBL; Thu, 17 Dec 2026 10:24:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 07EE440F85
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797503048;
	b=VN+WLOuhRN3KflaNATlaQd+L7Nc8N7p9y4kaWDNGO5kUDwWSPbBnDPkkkOdV1ck6skz/
	 UrD8oDMsrXbwp/T7OLgQs4C6JRRdiCTBkp1dg4JdPQJdp9XFNoLjF44CnkjyFhlzDgUID
	 3w0iRYiOA6JYwHirNFq9jIdnl1v8tx+aKAzrOo7V4Z1B2vu4lRlL1vVAKGHdXwb2/sMDB
	 QQFK2Du5hP83vq9qoYrwb+u8JPtE7ixYSYAfgbHmG96KAURxzB3+mEhg2DMQ3Q8Rsemen
	 3QUts0QZ2pRcpuf3auWQ5foYk8vZalVA5zPXOPcIjHlYIFUlBNmb/9V9lH/vM6H5rlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503048;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=e0J7yU000447XPjLCE56BmbPtJJx2Q1VKkpqa4VUtzo=;
	b=gzPjCkqmNtnVTZEh57v5cBYtIC3Wyq7d+I1Dv0ICKGXVJq8YG0kNS1D63YSfKdaNVT5A
	 xcwliGRUPmgcb58sU7phOxm1dm6K4+r1xdq/qqx79WgbwCDgAZ0UhzcNZ4eTCwJqK7dFN
	 O4KB8DfVUsR76ymr47fyWvBHwWhUXOoCh/viXkS1lGgzSWPOhYe3l691zygrUR5GSCWkT
	 CMK1hXPfMSJePju+7sylt+Ii+fu0d/3ewKPKA13c5dJMoZ9NLYx8IH7LAW6/uqdxWZvq6
	 RIBae4MSy90w/SFIpDn/eRTl9m7SwxkLMJFKy2UuRduqXsPnZ+c4uliSRDpG3ChfhUQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797503048;
	bh=e0J7yU000447XPjLCE56BmbPtJJx2Q1VKkpqa4VUtzo=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=7blMHtHZucUY9hO1vv6rNOAJFU+KJFhzxcPYtUb4bzCuOy8wKSqDEmQP3mx+unapo
	 f4HpFxnddRX0DEbkRuviLR2hQ2jX/PN0UdZewrKY6Nnnbzw1Mqx+J5cCx1PXnfS13G
	 8emcS0rg1R/6jOHaA18/fUkRYWKCPITcOOuDwqwE050a9/O55qj97R4eseJTPWJQls
	 DLgpYpbVANnMEV8BrkoU6a5zgDv74cMe4Odmi9b379y5E/TNRfjpXi832Gd/yBeVeK
	 lGXhNuQLffpF67wDfYQbv+RxswWQhjBckSwwgr/0x012jMmSSd+1x81KJQk/2i6Lgi
	 +sK2KsVnWsJKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 07EE440F85;
	Thu, 17 Dec 2026 10:24:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E8E51111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CF77960EE9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BmQvNQ3WQO-1 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:24:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D654160EE6
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=mkatrNy2
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D654160EE6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:23:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 54D6E401BD;
 Thu, 17 Dec 2026 10:23:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22EE91F00936;
 Thu, 17 Dec 2026 10:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503039;
 bh=e0J7yU000447XPjLCE56BmbPtJJx2Q1VKkpqa4VUtzo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mkatrNy2/eTBxdJHjtqwb6fsVC5ogyudoc62/iq5hrZpUKFkIvd2FjbqBVwtI22RJ
 UwZ03sUSsq8of7zbzbsCcsIDdfnOJULainng4DKgHe40jlWjaZbFpS0Otz06ua8Sp+
 VoulP7iFJbMIsRltQZkFWL26eD1K/Ux3GY5sO9ZUJL4Wj4GegDfMc6G1rZTTqmaD5S
 a9/+kb58je1nz/67mSIEzADsuKJ2mZmMHwpXpdQ5ObwMpVchojtfQSIbFlDNXICADV
 LYL+U1BgqN3MCRa4H1qrVsgIVRrlSgdTIhnGKx4e8ha5Lgf9jsIY92TVu8ufo8+mWg
 Nf0Kj/chEfSbA==
Message-ID: <sashiko-outbox-275026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v2 08/14] idpf: psp: add support for psp key
 rotation
To: "Stan Iliev" <stani@google.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261216102331.1525250-9-stani@google.com>
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-9-stani@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:23:58 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] idpf: idpf_psp_rx_spi_alloc() returns -EAGAIN after CP key
  rotation
- [Medium] idpf: idpf_psp_gen_sync() increments generation by 1 on
  multi-step CP jumps
--

commit 51207f319ee85e69146e69e82f27cdf4d8ed4ee2
Author: Stan Iliev <stani@google.com>

idpf: psp: add support for psp key rotation

This commit adds PSP master key rotation support to idpf, including the
key_rotate device op, virtchnl2 rotation request and event handling, and
tracking of the CP master key generation.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/eth=
ernet/intel/idpf/idpf_psp.c
> index 50ef5c037a384..94d508ba51f6c 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c

[ ... ]

> +static bool idpf_psp_gen_sync(struct idpf_adapter *adapter,
> +			      struct psp_dev *psd, u32 cp_gen)
> +{
> +	struct idpf_adapter_psp *psp =3D &adapter->psp;
> +
> +	lockdep_assert_held(&psd->lock);
> +
> +	if (!psp->cp_gen_valid) {
> +		psp->cp_gen =3D cp_gen;
> +		psp->cp_gen_valid =3D true;
> +		return false;
> +	}
> +
> +	/* Not newer, e.g. an RX key of the master key already known */
> +	if ((s32)(cp_gen - psp->cp_gen) <=3D 0)
> +		return false;
> +
> +	psp->cp_gen =3D cp_gen;
> +	psp->generation =3D (psp->generation + 1) & PSP_GEN_VALID_MASK;
> +	psd->generation =3D psp->generation;
> +
> +	return true;
> +}

[Severity: Medium]
Can advancing psp->generation by only 1 when cp_gen jumps by 2 or more
cause stale associations to match packets decrypted under a newer master
key?

Hardware keeps two master keys on opposite SPI key-phase bits and
increments master_key_generation on each rotation.  If an association is
created at cp_gen N (phase 0) with generation G and the CP rotates 3
times to N + 3, hardware holds {N + 3 (phase 1), N + 2 (phase 0)}.

Here psp->generation advances only to (G + 1) & PSP_GEN_VALID_MASK, and
psp_assocs_key_rotated() only runs once, leaving the old association
valid at G.  If the RX path derives the previous phase generation as
(psp->generation - 1) & PSP_GEN_VALID_MASK, N + 2 aliases evicted key N.

Advancing psp->generation by min_t(u32, cp_gen - psp->cp_gen, 2) keeps
both active and previous generations disjoint from evicted keys while
still avoiding wraparound on multiples of 128.

[ ... ]

> @@ -157,6 +216,19 @@ static int idpf_psp_rx_spi_alloc(struct psp_dev *psd=
, u32 version,
>  		return err;
>  	}
> =20
> +	idpf_psp_gen_sync(adapter, psd, rx_key.generation);
> +	if (rx_key.generation !=3D adapter->psp.cp_gen) {
> +		memzero_explicit(&rx_key, sizeof(rx_key));
> +		NL_SET_ERR_MSG_MOD(extack, "PSP RX key of a stale master key");
> +		return -EIO;
> +	}
> +
> +	if (psd->generation !=3D gen) {
> +		memzero_explicit(&rx_key, sizeof(rx_key));
> +		NL_SET_ERR_MSG_MOD(extack, "PSP master keys rotated by CP, try again");
> +		return -EAGAIN;
> +	}
> +
>  	key->spi =3D rx_key.spi;
>  	memcpy(key->key, rx_key.key, sizeof(rx_key.key));
>  	memzero_explicit(&rx_key, sizeof(rx_key));

[Severity: Medium]
Should idpf_psp_rx_spi_alloc() discard a valid RX key and return -EAGAIN
after an autonomous CP key rotation?

-EAGAIN is not documented as a retryable error for PSP_CMD_RX_ASSOC, and
existing callers such as the PSP selftests do not retry it, so connection
setup fails on the first allocation after every CP-initiated rotation.

idpf_send_allocate_psp_key() also already incremented
adapter->psp.keys_allocated before the key is discarded here.

Refreshing pas->generation from psd->generation in psp_nl_rx_assoc_doit()
after psd->ops->rx_spi_alloc() succeeds would let the first allocation
succeed without discarding keys or exposing -EAGAIN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102331.1525=
250-1-stani@google.com?part=3D8
