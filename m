Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4699F606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=tBGTodGu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KsPV3At8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 286FC8085F;
	Tue, 15 Dec 2026 19:34:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id THK7Ct6-knwd; Tue, 15 Dec 2026 19:34:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D56181F4E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797363293;
	b=FwG2a5VVHgavsBxXN/rDyfdZJM8WldYeHWKJs232HxPi6736XTI8mjgQAC42oZFedUHa
	 r3oeWAc/YHva+53oe0xVOQkke+hXhi6GPSWB6M4u4T7FyXGm1uiX5erVZKXJkGZcmry0S
	 x2GDCdW2Nm907CYnd/XSRDcKv8yGOMct77TBlUdpOxeUNt3mGoXT0FEAWn6/jvHA5urPj
	 JWg2E512XiSgpeyLcJh2/Ph3VZYdCPGyfMnfwxsMeqXfb6GJiI6WWzW9GkDKt/SWUwIpn
	 bAIbXLnIvyqWFZJEYFPoD4RjjA1FFme35B3wpHsHMFK8tub+DaQfszZyjP4j4Ls/jeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797363293;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=ntlx6EH2agqOPfVs3szFhDUxMiXVIbl4Y4icU2iRP5g=;
	b=cH6ed5lQ8JhXEPYykS/h0vG4sUCbDH0ji51v1CNytTG1c9oLOWxgAVsgmYEa5VJBAmrc
	 NhM4EigRu+SnsdVIqPB/iz+3sZOLrUMfS5AZrQGVk+aFKwS+GJto+laeRGXEOFFQetgKt
	 02KpMKgwXv4sKikYbKLA2I05Lty3ZuWCMLLIN1jC4nfVfAnSoynzg38jvkaUrZBeXwRoL
	 3fantYkSLpQ5Z/e7aQXjGxbNFgt24vkOCz7vzV9YqVfWiMDwNpdSGPH+uDtQT/fc2IODw
	 CNynZ8+9Zfb+9VQd4DY4KtP+fxsE1gh3BMKuhfvdCMbqvx3c6utyZ0z6XWfK0m6gaVQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797363293;
	bh=ntlx6EH2agqOPfVs3szFhDUxMiXVIbl4Y4icU2iRP5g=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=tBGTodGuNsfktV2ldz4hAHMr+UGDcCjxa9X3h1MlPjMO5AYvxtrG5yLj30D9ppYUc
	 ee14w+mNCSrprCd1Xf/VQyqF4XWo/MOvlrxGkeizBkChsZO409FYMWtf4JMM0EwGbY
	 g4xgqVPB9pRGZ0QRsaZhI1TCjIwlCn7DATi8iQfGY5gXOo32hdMtZ9O+G3vjXVnarb
	 Mej/mPjgw7of+bTHbIeIxkmCLMzl+z1rPKJdOlqJPUEyVOjrsk8C+NnkC47G8ECbLm
	 QKOWUYBiFoJ6Nb+TlHEyjBl+fme/LnrOHXKpVtR7VFOnbx1OIqNGQeY23nk1K0WObm
	 9ijrvFc9+Qy4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D56181F4E;
	Tue, 15 Dec 2026 19:34:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C18D61BF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:34:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B35D7400D8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:34:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rZhKye1JP3Cw for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:34:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org ADA08400D0
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=KsPV3At8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ADA08400D0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:34:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A3E90621D5;
 Tue, 15 Dec 2026 19:34:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 490061F00936;
 Tue, 15 Dec 2026 19:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797363288;
 bh=ntlx6EH2agqOPfVs3szFhDUxMiXVIbl4Y4icU2iRP5g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KsPV3At8m6XRysuN0SJlmXTAWKqO698pqMcPw5hTpAUg2o4eMub5QrSL+slzgFxYs
 KLCbeYjsAjMOtzUpRK45P3K5UAkYae9qDetPSzBZsEZtS+qdQ7NH3rKwSMuuZQMmRq
 wH8bVPEON5gPnHDRdjLDQzAJtSJIx2gB++DOOhBPlXOawMasD2u1Ua97KAsWVa1uB5
 jj5jGt65F1GWACHkr6kOrISGg9irFmIZJsG4r8iDmM6T0kOy8SqstWAm2dZ5m31jUP
 grC55ppdIZHBYIH30ZEcX6bq+wDXxJXWvIKzQCAUJvFU3E2NcWCFhigtCgep5hJU+Y
 dn11BwwQwonBA==
Message-ID: <sashiko-outbox-271342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v6 06/13] ice: create flow profile
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215191529.23032-7-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
 <20261215191529.23032-7-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:34:47 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ice: wrong MDID offset in ice_flow_xtract_pkt_flags() field
  vector
--

commit 32ea9ab5be2de828363c6d132960101fa6715024
Author: Real Valiquette <real.valiquette@intel.com>

ice: create flow profile

This commit adds ACL flow profile creation for ethtool ntuple filters,
including packet flags metadata extraction in the field vector and shared
ntuple input validation helpers.

> diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethe=
rnet/intel/ice/ice_flow.c
> index 1887a4ebb200d..57e5f1941f2a9 100644
> --- a/drivers/net/ethernet/intel/ice/ice_flow.c
> +++ b/drivers/net/ethernet/intel/ice/ice_flow.c

[ ... ]

> @@ -990,6 +991,44 @@ static int ice_flow_proc_seg_hdrs(struct ice_flow_pr=
of_params *params)
>  	return 0;
>  }
> =20
> +/**
> + * ice_flow_xtract_pkt_flags - Create an extr sequence entry for packet =
flags
> + * @hw: pointer to the HW struct
> + * @params: information about the flow to be processed
> + * @flags: MDID selector identifying which 16-bit range of Rx/Tx packet
> + *	    flags to extract (see enum ice_flex_mdid_pkt_flags)
> + *
> + * Allocate a single field-vector (WORD) extraction sequence entry for t=
he
> + * packet-flags range selected by @flags.
> + *
> + * Return: 0 on success, negative on error
> + */
> +static int ice_flow_xtract_pkt_flags(struct ice_hw *hw,
> +				     struct ice_flow_prof_params *params,
> +				     enum ice_flex_mdid_pkt_flags flags)
> +{
> +	u8 fv_words =3D hw->blk[params->blk].es.fvw;
> +	u8 idx;
> +
> +	/* Make sure the number of extraction sequence entries required does not
> +	 * exceed the block's capacity.
> +	 */
> +	if (params->es_cnt >=3D fv_words)
> +		return -ENOSPC;
> +
> +	/* some blocks require a reversed field vector layout */
> +	if (hw->blk[params->blk].es.reverse)
> +		idx =3D fv_words - params->es_cnt - 1;
> +	else
> +		idx =3D params->es_cnt;
> +
> +	params->es[idx].prot_id =3D ICE_PROT_META_ID;
> +	params->es[idx].off =3D flags;
> +	params->es_cnt++;
> +
> +	return 0;
> +}

[Severity: Low]
Should params->es[idx].off multiply flags by ICE_MDID_SIZE (2) here?

ice_flow_create_xtrct_seq() passes ICE_RX_MDID_PKT_FLAGS_15_0 (20), which
is a 16-bit MDID index, whereas struct ice_fv_word.off for ICE_PROT_META_ID
is a byte offset (compare ICE_PKT_VLAN_MDID_OFFSET =3D ICE_MDID_SIZE *
ICE_PKT_VLAN_MDID in ice_protocol_type.h, which is 40 for MDID 20).

Passing the raw index programs es[0] in ICE_SID_FLD_VEC_ACL with byte
offset 20 (MDID 10) instead of 40 (MDID 20), which contradicts the comments
and prevents profile reuse with DDP ACL profiles that extract MDID 20 at
offset 40.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215191529.2303=
2-1-marcin.szycik@linux.intel.com?part=3D6
