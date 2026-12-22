Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECDB606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 19:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=auk1sjbR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+VHqwgi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E9F6840675;
	Tue, 22 Dec 2026 19:46:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id efsh_iVmKn3v; Tue, 22 Dec 2026 19:46:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 22B574067A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797968796;
	b=djxyCee7zfXHpq3l8zkOLzvmul7eoTynFguqpzmUCoNlM3kCAZw70A/OPEQmTnHzgiip
	 mw9DrdgnVjeX2daCDXLdB+Ze++Jc4W3FIGnJpeadHvAEpJlxAasYqKHqfyWX2PuVS/mzr
	 V2pblioiIXM9D3m0hX7u11M9zZxkM/RRThPrOOzFfmk3Wj4Sa8MbVVJitVISyEP89sr/9
	 uX7H0hr+5kYIo38dA+/ljhqHgSKl7O4jysI1BotE1VbkTJkPpP8ODTRlsd0J3OmiWuHQ1
	 hVI07327bbmlSOOxDaxPVbG5VKo78waE707HbMzInqrSNqVvYD2xrlyHiMWFFvY3BqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797968796;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=r/Xye/+BFRypiEJb41FGByZKdrN53SVcR33SJMYDioo=;
	b=B9s648OZ8qKCH2f59WUBtbh+8H1bLij9TfTi3gDIhZyVXDf6WTYpgzjy09IJrtkqxNc5
	 88uto/nnaxZw3yECLvlyeIkTN3shZFb7RnzzqLgWYnCUijpqw03jdpnwb2+ojK2VXec58
	 pgi6SVpRdF5qFy5xQBomdrucmdR16ZwV9cc9R/UgoCp3NK7fibh93bMO+0aXlcattVbeb
	 AozNnNABP8nU6M2R6YwkBm3qaWv+phS2TSrw0G1fPHwRJWpFrGqQyl222QUH4O3bK7uu0
	 tcdkwPny3ONPFryYK3AV44xZHuj8rtJp4W8ZSvGc81qk0IkRcdOXMHWcf+7TAf2laEw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+VHqwgi;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797968796;
	bh=r/Xye/+BFRypiEJb41FGByZKdrN53SVcR33SJMYDioo=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=auk1sjbRJ1FLcTl5yiChpNVEYkgbqxciWUcTP42B/MLZ39RUOrvSwVmvB0XEKtrhF
	 6u99twTItFB2a9hs35YRNyi5KgBoAy5Lpm86XMSBSraGsdByVqtOW+qtNXnSRSoOCf
	 uOkfuJChELowBaAz3C1QQtv1aUnMwRqv8bx3LC7l3k+uU2rZrZ139hfbC5PEXonj3/
	 zH6Z/npu9a2LznwwS322USItyJyWitIr+oSsvLQBmjDnFtpjTGDyntyAVGjzIxyOMs
	 mHReJfWMbEiXsokuWzaWQO3gbr/di82QhqHnrw06wnUvZR/AI/1HIzVyTfnnigcBNu
	 z0ZA/w47xU2iA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 22B574067A;
	Tue, 22 Dec 2026 19:46:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C2D3E1A6
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:46:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A95474067A
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:46:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qdxzh-JuO3AX for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 19:46:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A5CC640675
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=i+VHqwgi
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A5CC640675
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:46:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 66D12600F9;
 Tue, 22 Dec 2026 19:46:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086DC1F000D9;
 Tue, 22 Dec 2026 19:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797968792;
 bh=r/Xye/+BFRypiEJb41FGByZKdrN53SVcR33SJMYDioo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=i+VHqwgifdmNFrdwL0XeVY/uIX1GvtMvYgma5WnpGZxcR3xOhX0RCW6ahumuABdWq
 AUhZCHyDuNfl/1BJT5bztMBN3j8/tZ+92ag0NP8fG5NIrula0SMROYp/rnK8RspFiG
 4Wr4eY+o6DpExW31LqIi8/EnJv9GPRUexcx3WmUa9BXINNhDZU70JVLmvWy5EDkRYk
 Br5SpEbJwZoLZjZLCJLg46rMWQeXVemZhrtQuEjMT8feqUcHWnamCGI0Ffod126qtt
 RkCWjbLPGPJ89A7dGVCTXBTwoklJl50D5ENcp4z3rv3LWxXBGihUzNMav0JF1w0mKB
 rxcZfMHKu/1Sg==
Message-ID: <sashiko-outbox-284889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] idpf: wait for the reset completed state in
 idpf_check_reset_complete()
To: "Brian Vazquez" <brianvv@google.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261221194622.948378-1-brianvv@google.com>
References: <20261221194622.948378-1-brianvv@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 19:46:31 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] idpf: strict rstat check in idpf_check_reset_complete() breaks
  VF re-init
--

commit ece14954b0bbd9eabefc13e7e480ca2123479c1a
Author: Brian Vazquez <brianvv@google.com>

idpf: wait for the reset completed state in idpf_check_reset_complete()

This commit defines IDPF_RSTAT_COMPLETE (0x01) and changes
idpf_check_reset_complete() to require the masked reset status register to
equal IDPF_RSTAT_COMPLETE instead of any non-zero value.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/eth=
ernet/intel/idpf/idpf_lib.c
> index bf59d63bb7ec8..a07b2a771d58a 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1898,7 +1898,8 @@ static int idpf_check_reset_complete(struct idpf_ad=
apter *adapter,
>  		 * register for us yet and 0xFFFFFFFF is not a valid value for
>  		 * the register, so treat that as invalid.
>  		 */
> -		if (reg_val !=3D 0xFFFFFFFF && (reg_val & reset_reg->rstat_m))
> +		if (reg_val !=3D 0xFFFFFFFF &&
> +		    (reg_val & reset_reg->rstat_m) =3D=3D IDPF_RSTAT_COMPLETE)
>  			return 0;
> =20
>  		usleep_range(5000, 10000);

[Severity: High]
Can this break VF re-initialization when VFGEN_RSTAT is already in the
active state (10b)?

idpf_check_reset_complete() is shared between PF and VF. On unload or
unbind, idpf_remove() sets IDPF_REMOVE_IN_PROG before calling
trigger_reset(), and on the next probe idpf_init_hard_reset() calls
trigger_reset() with IDPF_HR_DRV_LOAD. Both paths are no-ops on VF:

drivers/net/ethernet/intel/idpf/idpf_vf_dev.c:idpf_vf_trigger_reset() {
	/* Do not send VIRTCHNL2_OP_RESET_VF message on driver unload */
	if (trig_cause =3D=3D IDPF_HR_FUNC_RESET &&
	    !test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
		idpf_send_vf_reset_msg(adapter);
}

Because no VF reset is triggered, VFGEN_RSTAT stays at 10b from the
previous session and idpf_check_reset_complete() stalls for 10 to 20
seconds before timing out with -EBUSY, leaving the VF uninitialized
without netdevs.

Accepting 10b on VF when no reset was triggered (such as IDPF_HR_DRV_LOAD),
or triggering a VF reset on load, would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221194622.9483=
78-1-brianvv@google.com?part=3D1
