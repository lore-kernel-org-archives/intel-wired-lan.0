Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E64606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 16:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=t8roki43;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLJmox3s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5CF9660AFC;
	Thu, 10 Dec 2026 16:29:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cOLv-YLDn9HN; Thu, 10 Dec 2026 16:29:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7C46D60B01
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796920180;
	b=nsPSePphZuaAA1u0YoYnU9ndyl1RQ1SFTMHFNRZkJ+G+dnZqi/U93Wjsc053rokoR+x5
	 Xhre2/ek4pMpjpqHgGNZfxJrD3+xzCcXi8/TCPm5JhK8G16i6dFN5y7iCgAMDzngg+Y68
	 XidnJkL/e2z25DCH4Fd6VcEtViYKFIigEglKSmGqWnML07T3g49IC/xVX7MVNTlLWToFj
	 7lQTB6cZw+tV1U7PT7nIhVs9CuFSb67SxSOXTsb3InyuJiQB4CJWuv1DitoXVmi1AefeQ
	 pS4x9+hNMgzSgPLLQzHQCARwGNPYXUVIgEXT3bmOUIRCu9Fcc4nKmPdJY5EEJHpQh/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920180;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=L2G25xsU6303J3R7vxWMGajvjf52STiWhW8FBh6p1WU=;
	b=JHIBrEI4cvr8yddmbzYTtkqAeAPLjVjRyi+cBzX3wIylnLEHmtZ2x7V+5fzJfjBQylvW
	 rHGXTrlLtpN9JIUi6ipzY8BSL4r4kYim0i/NWEzDELO8GsdQLxN5DHm7x3wNR/zA3fFCR
	 ldh0/7M/PKXUAw5QsLp/GiAkeOCbHTR5OR9H6W+DcB6coMMCw5HqpZ3bn2a0WrHCsPX/T
	 z57lO76RBq9HOCm4lVWz61WyacCjBRrKeauinTDg3e+Mbrke2mjXPPOkOKc+lnix6GDPv
	 o2YUk8Ch5HD0jmnUracLwytslSmtzwQfewsN1+Ao8sVKHAnFiccWsi+zDeHIMUpm9iw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796920180;
	bh=L2G25xsU6303J3R7vxWMGajvjf52STiWhW8FBh6p1WU=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=t8roki43NvMRADjVEK9iOiLOt/e4dsqS4Wpb2U9HI6lD2smBPk2ykUrBAktICaI9v
	 4RE8ptz0zcVyYOggl3u53JaRS5Gpi2gW8v4NWgO88ACs5ab4SsxLKlOSDepzItChgL
	 dtwxnKZ2alfFVn4E+p3mTE88ywgLegR0GHpXwNaCOZXL25aDY1rCTl/WUWV5l+YB9V
	 GVXGcGczlII9ICyvVua5/fnw4fxuvK5cCcQ1aVZgM1WcL5B8ksXeN1LIHdTQfzSFnd
	 DxcpcuzQrGGp3hi1bLuuPxQGSv6h7zJQQta4FVCl9QBx2Y3yG4np1hdZrg9JDJsX7C
	 eBb2GiMkvMx4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C46D60B01;
	Thu, 10 Dec 2026 16:29:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A91D62FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:29:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8F36D400BE
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:29:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t7x--dMSoSgC for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 16:29:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8A9BC400A8
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=VLJmox3s
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8A9BC400A8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:29:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2DED262DA7;
 Thu, 10 Dec 2026 16:29:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61371F00936;
 Thu, 10 Dec 2026 16:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796920176;
 bh=L2G25xsU6303J3R7vxWMGajvjf52STiWhW8FBh6p1WU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VLJmox3sO5xAp7s+Xk+ZewfmWTEMOsn5pWmwk5gYf2BZ5B3IO1EfLj20+LE5GKei0
 HfmqSRr5FEJuF/leTmjCG4L6N1e40lMMkcQU1/UcGIktt9bL2+Fcx5F4RfbcZksNYj
 B0VAIrk+bf2KgC67Zkzf/Fo0WHIqfN6R9OkfcKwY4hLmc8Pqek8MuaLEJyDUkuK6qu
 AQHdHRkhwsBK+gwl5dyvZ4QVdTtuR83r6Z51c8X6eaCsn+hFTfCr0YB4mFsRrSxBKh
 +CkK4NkZz38KbcSE93cleF1clNlUJG7etYS6FyalvBoiSAemgN0sx6LcOXLBrf6xKw
 piN3ELCKpbadg==
Message-ID: <sashiko-outbox-261604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v3 1/2] ice: release the profile ID on
 ice_add_prof() error paths
To: "Jakub Ramaseuski" <jramaseu@redhat.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261209162833.2006828-2-jramaseu@redhat.com>
References: <20261209162833.2006828-1-jramaseu@redhat.com>
 <20261209162833.2006828-2-jramaseu@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:29:36 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ice: redundant ice_write_es() on unwritten state in
  ice_add_prof()
- [Low] ice: ice_add_prof() OOM unwind calls allocating
  ice_free_hw_res()
--

commit 0457d890df370fe207df6f2772ab773cd22e4aae
Author: Jakub Ramaseuski <jramaseu@redhat.com>

ice: release the profile ID on ice_add_prof() error paths

This commit frees the newly allocated profile ID in ice_add_prof() when
ice_update_fd_swap() or ice_update_prof_masking() fails, and drops the
profile reference when allocating struct ice_prof_map fails.

> diff --git a/drivers/net/ethernet/intel/ice/ice_flex_pipe.c b/drivers/net=
/ethernet/intel/ice/ice_flex_pipe.c
> index 2a054d3abd466..b7d159b3da6da 100644
> --- a/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
> +++ b/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
> @@ -3065,14 +3065,20 @@ ice_add_prof(struct ice_hw *hw, enum ice_block bl=
k, u64 id,
>  			 * during Tx.
>  			 */
>  			status =3D ice_update_fd_swap(hw, prof_id, es);
> -			if (status)
> +			if (status) {
> +				ice_write_es(hw, blk, prof_id, NULL, false);
> +				ice_free_prof_id(hw, blk, prof_id);
>  				goto err_ice_add_prof;
> +			}
>  		} else if (blk =3D=3D ICE_BLK_FD) {
>  			ice_disable_fd_swap(hw, prof_id);
>  		}
>  		status =3D ice_update_prof_masking(hw, blk, prof_id, masks);
> -		if (status)
> +		if (status) {
> +			ice_write_es(hw, blk, prof_id, NULL, false);
> +			ice_free_prof_id(hw, blk, prof_id);
>  			goto err_ice_add_prof;
> +		}
> =20
>  		/* and write new es */
>  		ice_write_es(hw, blk, prof_id, es, symm);

[Severity: Low]
Are the ice_write_es(hw, blk, prof_id, NULL, false) calls needed on these
two error paths?

ice_write_es() only clears hw->blk[blk].es.t, es.written, and es.symm,
none of which are modified until the ice_write_es(hw, blk, prof_id, es,
symm) call below.  Both branches could also share a single error label
that only calls ice_free_prof_id(hw, blk, prof_id).

> @@ -3083,6 +3089,7 @@ ice_add_prof(struct ice_hw *hw, enum ice_block blk,=
 u64 id,
>  	/* add profile info */
>  	prof =3D devm_kzalloc_obj(ice_hw_to_dev(hw), *prof);
>  	if (!prof) {
> +		ice_prof_dec_ref(hw, blk, prof_id);
>  		status =3D -ENOMEM;
>  		goto err_ice_add_prof;
>  	}

[Severity: Low]
Can this rollback still leak the firmware profile ID under memory
pressure?

When ref_count[prof_id] drops to zero, ice_prof_dec_ref() clears the
software state and calls ice_free_prof_id() -> ice_free_hw_res(), which
allocates its AdminQ buffer with kzalloc(..., GFP_KERNEL).

Under the same out-of-memory condition that failed devm_kzalloc_obj(),
that kzalloc() can also fail, leaving the profile ID leaked in firmware
while software tracking has been cleared.  Pre-allocating prof before
allocating the profile ID avoids needing an allocating unwind path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209162833.2006=
828-1-jramaseu@redhat.com?part=3D1
