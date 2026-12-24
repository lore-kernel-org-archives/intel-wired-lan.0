Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB1A606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 05:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=RIPhp+72;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvTbCPVD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A9CBA40B3C;
	Thu, 24 Dec 2026 05:57:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XMIyFL1a0mB8; Thu, 24 Dec 2026 05:57:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A35ED40CB2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798091846;
	b=HyBETtJi3xhkSwzDWVvg7wv+qwWstAfNh4x9jknbTr7krNuJip/2qBwksfKKqTK/eroa
	 iRR8wXKlGET/iDEQRZxg8cpvOPN8f8krozDC3QpDCHF80HeSPG8No4SNfqvuE5GMIGovp
	 vRFFdr4C0xiocxWbwvIv8TI9VmmyjvqZOMds0FImfhOVGuEHEPRd6DM/NrFuV7MbVfEIa
	 ePVlHjqvny2ePd7TSiax372vC6hFxtLz66tj5KXCRudIu3U+Z6CX1qjasc6fhJgoVnxpj
	 1mp1EORjSamxtC+wWcNg7sjJMcl2QzNZ0xXDfi3WwnwTlk1FamDWJm6/MeDoY/UqQNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798091846;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uoV+DYKa109PoJY5TLnaK9i4KmMlStt2G4IdG5o9LCI=;
	b=pR4SePqHU1Ndxfl8MceOn528L8nPM0kvWVrdR7X4dxR9UeNlmIEfZ4VsaGmNAamO2et9
	 oN+xOEA88F+Yl1d4sc2fcRNAGfPYZeTXS0lD4hJZlkawofx8K1Fgyygg8jWPUnNw2Dgzi
	 ONkiFg/zxAbX8qbRfJx9rIQy1QWZBszHGL1bTT1DY0xfKVSINvXbZxJamEB/zTb9DT8O0
	 MvFgMGxzNBGdFVAsT0/jF3jUHdkGFsaOhdC1WtRffWnnIgYHtRjU2/lCpCtVF12e9janc
	 cy6TO9ie5xAISwpmNZsxarmEs1LRk92SPEfex6phSh3FZpzDDdHxvZca3omDkeCwIDg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798091846;
	bh=uoV+DYKa109PoJY5TLnaK9i4KmMlStt2G4IdG5o9LCI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RIPhp+72lHqlMPomJ0wH6YNIiN21ae7a2mXBxvT5B7H46eW6/J3a/cYGY50GgmJjL
	 MVtEH3yqdhT+i1/qAc6W5R1LxNm6WrTNnBmT1MGCDP5IOvPm0lUjSfEG01WV13Ie8k
	 vd4EZXijcpdTduh+TbUD9qv+GDyJ5ciS4lutC9XNQn5udyZyB8TEbQyPQbwAj6Uqee
	 LTsW8NMVDomP30X/SkQAec3Zdlv0bB115qQaLYqP5GrVrnvwKEBPtmoQMFncQmzSQo
	 B/D5kX7JjmTOZz7qPUgV4PJenI7SFoGNATs4I957ujwsjfQHnTb6B9v5/pvTDZpUA9
	 QnG54Hd3GJBHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A35ED40CB2;
	Thu, 24 Dec 2026 05:57:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EFD32F5
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 05:57:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 606484008F
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 05:57:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YPUviO4fhag7 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 05:57:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5B5E14008B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=BvTbCPVD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5B5E14008B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 05:57:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6A19D4125A;
 Thu, 24 Dec 2026 05:57:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30231F000DD;
 Thu, 24 Dec 2026 05:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798091843;
 bh=uoV+DYKa109PoJY5TLnaK9i4KmMlStt2G4IdG5o9LCI=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=BvTbCPVDX1GaKFPaeFFen0x8pZWXvkNyc7TR8NWyCSTp9HyWnLlqPY9STN1i3ar1z
 Iz68erNRRSbMtjsMxsVArE4QNnpNG4429K9U6WFzNQK6ykzcfY3hEE4YQDeWh8YUhk
 oUgCFL5pxdie573kGyJ78Whs7AQus6I92G9wE3xcSZTp1OfWdpzmJbKvh11u8nolm5
 sqTqVF7JRdF9bUjLAdCutZ3PJnQe4io8Faeruy9CcTisvKFK+1BregE9/77bs856WS
 NtikKD/juWqDK9q8aDnWJZlwPwTb+ck8q9VuI+7RMfyLoRSyqhIMGYG3MV2AT4thIA
 RXmmjhkVZSM2g==
Subject: Re: [PATCH net-next v2] ice: remove unused smp_mb__before_atomic() in
 ice_is_arfs_using_perfect_flow()
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 05:57:22 +0000
Message-ID: <179809184239.179043.8846016813971340437@kernel.org>
In-Reply-To: <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
References: <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message gets the barrier semantics backwards.
- [Low] The commit body (above the '---' line) opens with "The earlier
  patch proposed replacing smp_mb__before_atomic() with smp_rmb() in…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is in the
  function being edited.

--

ice: remove unused smp_mb__before_atomic() in ice_is_arfs_using_perfect_flow()

This patch removes the smp_mb__before_atomic() call and its comment from
ice_is_arfs_using_perfect_flow(). The barrier has no matching write-side
barrier in ice_arfs_update_active_fltr_cntrs(). This is v2, which replaces
an earlier proposal to change the barrier to smp_rmb().

> The earlier patch proposed replacing smp_mb__before_atomic() with
> smp_rmb() in ice_is_arfs_using_perfect_flow(). On closer inspection,

[Severity: Low]
This isn't a bug, but "the earlier patch" means v1 of this submission,
which was never merged. Once this is applied, that phrase won't point to
anything in the tree.

Could this move below the --- line, next to the "Changes in v2" notes, so
the changelog explains the removal on its own?

> Because atomic_read() is not an atomic RMW operation, the existing
> smp_mb__before_atomic() is a no-op on weakly ordered architectures, and
> replacing it with smp_rmb() would add an unpaired hardware barrier.

[Severity: Medium]
Is this description accurate? It looks like the reverse is true.

The generic fallback in include/asm-generic/barrier.h is a full barrier:

#define __smp_mb__before_atomic()	__smp_mb()

Only strongly ordered architectures replace it with something weaker. For
example, arch/x86/include/asm/barrier.h has:

#define __smp_mb__before_atomic()	do { } while (0)

s390, sparc64 and xtensa use barrier(), and some MIPS LL/SC
configurations override it too. arm64, arm, powerpc, riscv and loongarch
don't override it, so they get a full smp_mb() (dmb ish / sync /
fence rw,rw).

That means this patch removes a real hardware fence on weakly ordered
architectures, not a no-op. The removal itself looks fine: nothing on the
write side pairs with it, and smp_mb__before_atomic() has no defined
meaning before a non-RMW atomic_read().

Could the commit message be reworded so it doesn't say the generated code
is unchanged on weakly ordered architectures?

> diff --git a/drivers/net/ethernet/intel/ice/ice_arfs.c b/drivers/net/ethernet/intel/ice/ice_arfs.c
> index 46f4b2940b41f..165862d531226 100644
> --- a/drivers/net/ethernet/intel/ice/ice_arfs.c
> +++ b/drivers/net/ethernet/intel/ice/ice_arfs.c
> @@ -34,8 +34,6 @@ ice_is_arfs_using_perfect_flow(struct ice_hw *hw, enum ice_fltr_ptype flow_type)
>  
>  	arfs_fltr_cntrs = vsi->arfs_fltr_cntrs;
>  
> -	/* active counters can be updated by multiple CPUs */
> -	smp_mb__before_atomic();
>  	switch (flow_type) {
>  	case ICE_FLTR_PTYPE_NONF_IPV4_UDP:
>  		return atomic_read(&arfs_fltr_cntrs->active_udpv4_cnt) > 0;

[Severity: High]
This is a pre-existing issue that this patch didn't introduce, but since
the patch edits this function: can arfs_fltr_cntrs be NULL here?

ice_init_arfs() returns void. If any of its allocations fail, it returns
with vsi->arfs_fltr_cntrs still NULL:

drivers/net/ethernet/intel/ice/ice_arfs.c:ice_init_arfs() {
    ...
	arfs_fltr_list = kzalloc_objs(*arfs_fltr_list, ICE_MAX_ARFS_LIST);
	if (!arfs_fltr_list)
		return;

	if (ice_init_arfs_cntrs(vsi))
		goto free_arfs_fltr_list;
    ...
}

ice_init_arfs_cntrs() also resets it to NULL when its second allocation
fails:

	vsi->arfs_last_fltr_id = kzalloc_obj(*vsi->arfs_last_fltr_id);
	if (!vsi->arfs_last_fltr_id) {
		kfree(vsi->arfs_fltr_cntrs);
		vsi->arfs_fltr_cntrs = NULL;
		return -ENOMEM;
	}

The callers (ice_vsi_cfg_def(), ice_set_features() and ice_rebuild_arfs())
never learn about the failure. In ice_set_features(), flow director is
already enabled at that point:

		ice_vsi_manage_fdir(vsi, ena);
		ena ? ice_init_arfs(vsi) : ice_clear_arfs(vsi);

So ICE_FLAG_FD_ENA stays set, and ice_add_fdir_ethtool() checks only that
flag.

ice_fdir_create_dflt_rules() has already filled in fdir_seg for
tcp4/udp4/tcp6/udp6. Suppose a later ethtool -N uses a non-default input
set for one of those flow types while no FDir filters use it. The call
goes through:

ice_add_ntuple_ethtool()
  ice_cfg_fdir_xtrct_seq()
    ice_fdir_set_hw_fltr_rule()
      ice_is_arfs_using_perfect_flow()
        atomic_read(&arfs_fltr_cntrs->active_tcpv4_cnt)

At that point it reaches this check in ice_fdir_set_hw_fltr_rule():

		if (hw->fdir_fltr_cnt[flow]) {
			...
		}

		if (ice_is_arfs_using_perfect_flow(hw, flow)) {

Would this dereference a NULL arfs_fltr_cntrs?

Other aRFS paths, such as ice_clear_arfs() and ice_is_arfs_active(), test
vsi->arfs_fltr_list first. Should this function have a similar check
before reading the counters?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179790806011.1290947.15861643170537249683%40otcaix.iscas.ac.cn
