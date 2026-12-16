Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63136606A322
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 16:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=v6Fu3ZvP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWjMvxfB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3BF0C605C9;
	Wed, 16 Dec 2026 16:43:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zJr3HIJgpUMs; Wed, 16 Dec 2026 16:43:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5FD0460671
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797439386;
	b=teACjl9/QsSlGwR64S8weIQsZMmUwbB97yxmBhQ5EeQs4d3jSsFX7wMq0rhGLcG9t8kr
	 NsLSckpWC48Fj5JRnVAAm9EUHMnMjqk/00vnXQ0W84CmqkcLQhtUVpm+I/qyugY9Awfyz
	 yFuAiilI/03X+4YOeI3YpkPYbZFgR4CdG5CEWUX3Jx/4GYBrD+yQCjoG93JXSPmVGPhLj
	 8lZwiBr3eH0ofrfzWsrfwM0AWzt00g/Q9DMjW3Ig4UJaUoqLrKlpChUHCu40FHSNrXnZq
	 GXog7iXyDBJMWlJ+9mb258uPIYRpP/LzxCARL3V7rhanpsniFyMtOEwuJzj272S2aRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797439386;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Z3tPiMiAKadu4wAwd3qc0ub0y9lvKOpYpGWQpPZch/A=;
	b=Dx8xZX6jkUC1O29yBpORNRUywq1bl2ibddeal3u2ihwf/wKrA56snCZ+BdjA8t2xlR3F
	 ul1iII87Ps4QGAIyuqETmBLqDUsIqQblDel5Kw0NwbIPQU4XOUdg0qlG5BW2+5vktQqw6
	 uPO7SwmaFmWU5LjMa9BqWgfgjCP6pB0u4bOG24KY6+LOBg67682SV8xgLIv17Vx/lmLrP
	 wIs31+ByNul1UkMrn5s/9FtWBJbqZzc9Je/LV7AJtMzHfyqG42n9GJZecU2bCgLmOeDcX
	 4cVJivEmdWHjNsuSgeCE/x69cvmrjQ9G+hAlPNbq21q6MfiuFm5Y56Y9zovxchUzv+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797439386;
	bh=Z3tPiMiAKadu4wAwd3qc0ub0y9lvKOpYpGWQpPZch/A=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=v6Fu3ZvPoG+2i3qK3YyFMmXMC4toR37hA6iR0Sn2A87A45FVwAE/H7A86ikjm7b9b
	 3OXFLXRkpSSbY+WWFd0tXG/fAEK0el0q0oYhLT54oTjwp2f86n4YguK13HhW1Yn5B8
	 tOsB4w5qz8W5HQW92tJP5jC+WheStv2Qb+AwJW9CXtIhmH2qbxIe5BoYeYl+SHn0Ec
	 4Er8EtpcMiU0+domADJIVz/O2ImG02c+Qji1mh6feIFtX99y2LZiBgUuX53xggGP1D
	 Mg6714uj/2bj/iRghx1LmBNFXeygAiAv0mnCkhwq3BoXiZLD2dc5ubUWKb4g0uY7T/
	 9JH8AmV9jPSZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FD0460671;
	Wed, 16 Dec 2026 16:43:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 705FF2FB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 16:43:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6D3F940C56
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 16:43:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BAX4w2YY_KeA for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 16:43:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 72C9540C19
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=XWjMvxfB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 72C9540C19
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 16:43:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0F2AD43202;
 Wed, 16 Dec 2026 16:43:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D48451F01568;
 Wed, 16 Dec 2026 16:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797439381;
 bh=Z3tPiMiAKadu4wAwd3qc0ub0y9lvKOpYpGWQpPZch/A=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XWjMvxfBwiGpc2e2gw5rCvvTHMjnT7gonAFcQAT2KXqnJ6RkNcCQSgLbm3HS8SanE
 DV1uSedqCWCeVrPjL2625O5mCxwoxXogd/VP1vpjPYscbx5BKK9M+OTjIX1v3JATFl
 dAp/smCEAndzEDLHoa/MH53KvoKNC+yzWUUlrzexfImePrWRstHdym7Gcn5GfeY73F
 zLAO6zN4FzV4+gYVro8ZLWgPPjQhNjF/RYqbE6Ljf24+1sW2PztWaUOTKmyp+KYYVj
 GbOFChmWFFCT+9ExeP7qHLytGCEXxrCGwM6QTePZncSvznmpmjunMaLglp5GQO0Fp5
 zvDi0Azl7D3pg==
Message-ID: <sashiko-outbox-273504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next] i40e: program MAC filters before restarting
 VSIs after a reset
To: "Tushar Vyavahare" <tushar.vyavahare@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261216124754.350390-1-tushar.vyavahare@intel.com>
References: <20261216124754.350390-1-tushar.vyavahare@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:43:01 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] i40e: i40e_rebuild() clobbers IFF_ALLMULTI after syncing
  filters
- [Medium] i40e: i40e_sync_filters_subtask() in i40e_rebuild() can skip
  filter sync
- [Medium] i40e: syncing VF filters under rtnl_lock() in i40e_rebuild()
  adds 2x AQ
--

commit fb79d75fc40b0cd0ff113ee48d35a15cf7880d13
Author: Tushar Vyavahare <tushar.vyavahare@intel.com>

i40e: program MAC filters before restarting VSIs after a reset

This commit calls i40e_sync_filters_subtask() from i40e_rebuild() before
i40e_pf_unquiesce_all_vsi() so MAC filters for rebuilt VSIs are programmed
before the VSIs restart.

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/et=
hernet/intel/i40e/i40e_main.c
> index c8337bef5dbf7..70694dd95d057 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_main.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
> @@ -11084,6 +11084,12 @@ static void i40e_rebuild(struct i40e_pf *pf, boo=
l reinit, bool lock_acquired)
>  	i40e_add_filter_to_drop_tx_flow_control_frames(&pf->hw,
>  						       pf->main_vsi_seid);
> =20
> +	/* i40e_add_vsi() only marked the MAC filters of the rebuilt VSIs as
> +	 * new. Program them before restarting the VSIs instead of leaving it
> +	 * to the service task, as the HW drops frames for a VSI without them.
> +	 */
> +	i40e_sync_filters_subtask(pf);
> +
>  	/* restart the VSIs that were rebuilt and running before the reset */
>  	i40e_pf_unquiesce_all_vsi(pf);

[Severity: High]
Does running i40e_sync_filters_subtask() here cause i40e_set_promiscuous()
later in i40e_rebuild() to permanently clobber IFF_ALLMULTI?

During reset preparation, i40e_vsi_close() clears vsi->current_netdev_flags
to 0.  With IFF_ALLMULTI set and IFF_PROMISC clear, the new sync call runs
i40e_sync_vsi_filters(), enables multicast promiscuous mode in hardware,
and records IFF_ALLMULTI in vsi->current_netdev_flags.

Later in i40e_rebuild(), i40e_set_promiscuous(pf, pf->cur_promisc) runs
with promisc false.  Without a main VEB (or with I40E_FLAG_MFP_ENA set), it
unconditionally calls i40e_aq_set_vsi_multicast_promiscuous(..., false,
NULL) and disables multicast promiscuous mode in hardware.

Because vsi->current_netdev_flags already matches vsi->netdev->flags and
__I40E_MACVLAN_SYNC_PENDING was cleared, neither i40e_set_rx_mode() nor
i40e_service_task() re-enables it.  Multicast promiscuous reception stays
disabled until userspace toggles allmulticast or flaps the interface.

[Severity: Medium]
Can i40e_sync_filters_subtask() return early here without programming the
main VSI's filters before i40e_pf_unquiesce_all_vsi()?

Direct reset callers such as i40e_xdp_setup() and i40e_reconfig_rss_queues()
enter i40e_rebuild() without waiting for an already-running
i40e_service_task(), which only checks __I40E_RESET_RECOVERY_PENDING at
entry:

CPU0 (i40e_rebuild)               kworker (i40e_service_task)
                                  !__I40E_RESET_RECOVERY_PENDING
i40e_prep_for_reset()
  set __I40E_RESET_RECOVERY_PENDING
i40e_add_vsi()
  set __I40E_MACVLAN_SYNC_PENDING
                                  i40e_sync_filters_subtask()
                                    test_and_clear_bit(
                                      __I40E_MACVLAN_SYNC_PENDING)
                                    i40e_sync_vsi_filters() ...
i40e_sync_filters_subtask()
  __I40E_MACVLAN_SYNC_PENDING is 0
  return  <-- skips wait
i40e_pf_unquiesce_all_vsi()  <-- VSI restarts without filters

Because i40e_sync_filters_subtask() returns immediately when the pending bit
is already cleared instead of waiting on __I40E_VSI_SYNCING_FILTERS, the VSI
can restart while filter programming is still in flight.

Separately, if i40e_free_vfs() sets __I40E_VF_DISABLE concurrently before
pci_disable_sriov() blocks on rtnl_lock(), i40e_sync_filters_subtask()
returns without syncing any VSI, including the PF main VSI.  Calling
i40e_sync_vsi_filters() directly on non-VF VSIs avoids both issues.

[Severity: Medium]
Will calling i40e_sync_filters_subtask() under rtnl_lock() trigger two
wasted waves of busy-waiting AdminQ commands across all VF VSIs?

Previously, rebuilt I40E_VSI_SRIOV VF filters stayed in I40E_FILTER_NEW
until i40e_reset_all_vfs() -> i40e_vsi_release() -> __i40e_del_filter()
freed them in memory with zero AdminQ commands.

Syncing them here runs synchronous i40e_aq_add_macvlan_v2() commands (with
udelay(50) busy-waiting in i40e_asq_send_command_atomic_exec()) under
global rtnl_lock() before i40e_pf_unquiesce_all_vsi(), marking them
I40E_FILTER_ACTIVE.

Right after, i40e_reset_all_vfs() -> i40e_vsi_release() sees
I40E_FILTER_ACTIVE and emits a second wave of busy-waiting
i40e_aq_remove_macvlan_v2() commands just before deleting each VF VSI.

With many VFs enabled, this extends the PF main VSI outage and global
rtnl_lock() hold time, undermining commit 024b05f4246e ("i40e: don't hold
RTNL lock while waiting for VF reset to finish").  Skipping I40E_VSI_SRIOV
VSIs when syncing in i40e_rebuild() avoids both waves and the RTNL delay.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216124754.3503=
90-1-tushar.vyavahare@intel.com?part=3D1
