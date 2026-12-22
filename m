Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89E1606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 03:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=d0ZbBNxJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLxU2wLX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 892B06074F;
	Tue, 22 Dec 2026 03:08:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d2OmRUZTV_zz; Tue, 22 Dec 2026 03:08:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0C8D06072A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797908937;
	b=BrmguXv03NXB6zmV1erCiLKrtLW9leh/Er9BHiwa7WLTXKYTnhrV7jwlXVTvmTybitpt
	 97rCJTbdYJbBW5u6YUTFnSS0z7aQe+iQ1velkTmhLMtjx2J7F8q3Ep6BVz8GvXYTDVj3p
	 6lqCKCsGpKgvx8dWf7WjP2HFWd9VVeCMx+0X53JJPho0jyjWlDmx5M38w3bg07OMIkxRm
	 D9PxTzPiP4G/2ZIb0oOyio8Pcg30SelmisedtlcoYUKF6C+jxk2utNEIAINsVMN9rb8im
	 9DGcmeDNBLVDJ8Erp3X+4ZZW+l0SPi8znjhPF1SAKyd1wpMgLbuUgdB+CipdWJ5GbJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797908937;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=SsmWc/jGtIFZiu1Y86Lf7Ut3EF7MPKp578YG+LKleeQ=;
	b=LyjhUFtTzALNnafvxwE3/8jnQ+hJE6gfIZlWF+VYaP4znd5z1Dh3yzcoRtj866n8RoeY
	 rZXTqwJujB2KmAx4q+Gr+hGK3pnW/V9pDisfVQt/8kvR6V3Z2x88hZV5bDmXE4sjI312V
	 lHZU9k9vqG0QmSpFwPLKTUqOkb1fv8m/igjg/JkfQh8fvW1/rCuaR9JuZRWRbZbdfuYjY
	 bxpCriDRKNJY1cYT54m+h08SasuTpiIzVOay0soTMbRyHXlMYw49n4XoVGGoWR5lR8QeT
	 rv4j5U2wlAReJkXo7Pk2xeEFa6I4zCs6pEYJPDO+8MN9MbSqag45v5vwD5MQZ0A5HCA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797908937;
	bh=SsmWc/jGtIFZiu1Y86Lf7Ut3EF7MPKp578YG+LKleeQ=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=d0ZbBNxJb3NpbPypVxksERGqoTnyrqOBLJpZEFoyGa5osEyPDo4HmhUcxcVEBIVOr
	 G5mVLBxOHsGLMklcDCuA+VkOaxwhZn2gEMYHiaQ+j9f4wZfPRYMNW+vG+5stz/YKMa
	 KlExZkJoDGN8m7JpELPEu/S7JBAgUVq+wYXhOFkByc4SjV7Njmj/uxzSpkZ2GUtaog
	 O4Loe/q4YnxEaHy3P93OQhGsTCtfQqFNHGhZE/otxX7I+3yjcztvHxO5oEQrMBCdCt
	 k1ncxtUl51i44XFPeXJs8twCyiEHt1bb2Xe2fdCJQIi6caac/5TPMai0/GIy0ij9x2
	 MNRjyEcWIujUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0C8D06072A;
	Tue, 22 Dec 2026 03:08:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E9280EC9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 03:08:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C6544403F8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 03:08:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uor7ThHCUhNg for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 03:08:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7E5C3403F6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=TLxU2wLX
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7E5C3403F6
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 03:08:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AEB3F613B2;
 Tue, 22 Dec 2026 03:08:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51EC01F000DA;
 Tue, 22 Dec 2026 03:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797908932;
 bh=SsmWc/jGtIFZiu1Y86Lf7Ut3EF7MPKp578YG+LKleeQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TLxU2wLX+hnxkfAoXlNczZpqiEdSYbKcAlngp6JdoTYVe7pUU/0QIeCu1meqinvwC
 SOd9GrimIueQlj3GsCxTGyPs/gbb5E5PhHsS0xykQuI5kED906CvpHhZq2nfm0SlL8
 9/E5g7lyU4YJq0YTafyyojLfTA0LsecPrXzJBcD+7nAg72aARfUxeqxkCedTjZpXWR
 0NhqIrkC0NBSDM3xDHKlNWSFuBNT3bCnrE26DY3FS0mjcgBwRjQ0B09MAFej/RnJU8
 zcygjPP6Oa24AmHTSJBXpvNuQbcbnPaxqpLGO8Kt4fq10afpYR5R97y4vl/HRDKNzw
 gPSmIrP/oN9Ow==
Message-ID: <sashiko-outbox-283667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 1/5] i40e: restore DCB state when port Tx
 suspend fails
To: "James Widner" <jameswidner2@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261221030835.2626358-2-jameswidner2@gmail.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
 <20261221030835.2626358-2-jameswidner2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 03:08:51 +0000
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
- [Medium] i40e: i40e_hw_dcb_config() DCB flag restore races with
  rebuild and link down
--

commit cd08232f7278993e99f6ec496b33570ac7ae3a6a
Author: James Widner <jameswidner2@gmail.com>

i40e: restore DCB state when port Tx suspend fails

This commit moves the PF reset request out of i40e_suspend_port_tx() into
i40e_hw_dcb_config(), clearing __I40E_PORT_SUSPENDED and restoring the
previous I40E_FLAG_DCB_ENA value when suspending port Tx fails.

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/et=
hernet/intel/i40e/i40e_main.c
> index abbc71e815ae3..4c092c6f450a2 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_main.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_main.c

[ ... ]

> @@ -7013,6 +7010,8 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i=
40e_dcbx_config *new_cfg)
>  	 * and suspend port tx
>  	 */
>  	if (need_reconfig) {
> +		bool dcb_ena =3D test_bit(I40E_FLAG_DCB_ENA, pf->flags);
> +
>  		/* Enable DCB tagging only when more than one TC */
>  		if (new_numtc > 1)
>  			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
> @@ -7023,8 +7022,14 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct =
i40e_dcbx_config *new_cfg)
>  		/* Reconfiguration needed quiesce all VSIs */
>  		i40e_pf_quiesce_all_vsi(pf);
>  		ret =3D i40e_suspend_port_tx(pf);
> -		if (ret)
> +		if (ret) {
> +			clear_bit(__I40E_PORT_SUSPENDED, pf->state);
> +			assign_bit(I40E_FLAG_DCB_ENA, pf->flags, dcb_ena);
> +			/* Schedule PF reset to recover */
> +			set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
> +			i40e_service_event_schedule(pf);
>  			goto err;
> +		}
>  	}

[Severity: Medium]
Can restoring I40E_FLAG_DCB_ENA here overwrite a concurrent clear from a
PF reset?

i40e_hw_dcb_config() runs under rtnl_lock() without checking
__I40E_RESET_RECOVERY_PENDING or __I40E_CONFIG_BUSY.  When multi-TC SW DCB
is active, a concurrent PF reset shuts down the admin queue, failing
i40e_suspend_port_tx() while i40e_rebuild() clears I40E_FLAG_DCB_ENA:

CPU0 (rtnl_lock held)             CPU1 (i40e_service_task)
i40e_hw_dcb_config()
  dcb_ena =3D true
  i40e_suspend_port_tx()
                                  i40e_reset_subtask()
                                    i40e_prep_for_reset()
                                      set __I40E_RESET_RECOVERY_PENDING
                                      i40e_shutdown_adminq()
  (suspend fails)
                                    i40e_rebuild()
                                      i40e_init_pf_dcb()
                                        clear I40E_FLAG_DCB_ENA
                                      rtnl_lock() (blocks)
  assign_bit(..., dcb_ena)  <-- clobbers I40E_FLAG_DCB_ENA back to 1
  rtnl_unlock()
                                      i40e_setup_pf_switch()

Because __I40E_RESET_RECOVERY_PENDING is set, i40e_service_event_schedule()
is suppressed.  CPU1 then finishes the rebuild with I40E_FLAG_DCB_ENA set
against a single-TC configuration, causing spurious 802.1p VLAN tagging in
i40e_tx_prepare_vlan_flags() until the next service timer PF reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221030835.2626=
358-1-jameswidner2@gmail.com?part=3D1
