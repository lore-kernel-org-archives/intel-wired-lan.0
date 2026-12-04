Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A07606A68D
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 04:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gu10FPhO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSWfUw1T
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8D22440C94;
	Fri,  4 Dec 2026 04:27:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1pV9bffFcpnf; Fri,  4 Dec 2026 04:27:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0491040C93
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796358440;
	b=YBs4hG4FfEMlGQ4LRRlJxrPJckgv7md+EHqizCu5bF6zaIiWg8+M8jYtUwtdrEWmqGQ8
	 xkLIVCdteDzcVz85cWi3BlDTzZLmUa/KGpGbWiYe51vMfhAeIyLWWOeZ597437ccWvUKw
	 gj1P7REwnvh8rlT/oWB7K4pZ7ccPjGa210h538qF6yRowOrRpR1lccW2B8Y/M/MCAESPu
	 D9MssZrdsjE0XiU1vhljia83OgOTpSLUSHJ8Auk70EDWUQTuId4BwOEsmuNZHxynFH6IQ
	 kDraGmLwm7wykIlLwbNtscVxFfO8KVa12c3dISa89t1P7OW698LMCgJpJJfNApatOxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796358440;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XsZjpz2Bj4VGYOSRiktEdn50kjwXyz6y6M0B1XN8RrE=;
	b=ZvKJpewxBB95FPTx10qgUlSdwrrmMVevtrudKePKhrZ2/2JWBat/TC6i+r5TFCWFo1cO
	 QH+jGSoTJmgk6wKgwGWOL587aWWiyASwqHMS65C7XAANr4DhHuZXN3HDm0fkZ3Jd7pM33
	 /DIXQAaa0yKgqiA2AwXQIKZyEGpnYAjG0hv+jFpo0CzrGClqw2dMC4p+lCBqWj42PXo7A
	 Or8IBp+53+xtC8268oaBgzc6wtD/FQKeRmAzDjGct4hUC6DgQPfSPfwkc2NLcDHbkYfEM
	 9wWpjJT9HeTVvjGrvBpffy/69V3d7vKm02SyLg0ZUEWm/kz0xVjoZD80myAvlXOf0+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSWfUw1T;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796358440;
	bh=XsZjpz2Bj4VGYOSRiktEdn50kjwXyz6y6M0B1XN8RrE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gu10FPhOAe0MolL5dmgfVm9dJCzr0ubsKUfAd+pOLrEWR5edFISQliLgtWyjYjF1w
	 iEtFVkXstJ6uJ6Vh0dOqMzZrNbTS10mEccm3UTnanM+qZf1hU/BKGkRhp10cQu0gLj
	 eo3YGKP1UjI3C/5QXVFLNuxW1E/eRdzfk0IhPWg4wRI4We9eZJU2kwYn8k/sxv+RDW
	 wyiBGIPmVlu8S0f0+B1wFEXqn63upMYZLhKtRFfLwQfdWG/xrmHguCrGzThzem/fQf
	 5c3cwC4n9o0VXItnGI1NvOruJOHSoBqCR4IOdhyKiI3GApK/AImt0NxYmuZa+TLdBQ
	 6wr2SYd1n9wXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0491040C93;
	Fri,  4 Dec 2026 04:27:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4434D2C7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 04:27:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2A49340C94
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 04:27:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6IOhmAQa_I9z for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 04:27:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8544D40C93
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=KSWfUw1T
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8544D40C93
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 04:27:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B6A7242A34;
 Fri,  4 Dec 2026 04:27:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED2EF1F00933;
 Fri,  4 Dec 2026 04:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796358435;
 bh=XsZjpz2Bj4VGYOSRiktEdn50kjwXyz6y6M0B1XN8RrE=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=KSWfUw1Tr89UQxmkOgya2/2TXuKjtww8VTkAARx+aBLpTzgLURbHQh666oOxpAb7y
 0rilUo3+ll6u2QTHHgD0Tkka/40LmdaxVVbDCvnNJcdSk6G2lv6AI9t6MncYtiA+s3
 NBVKG6CWZdZfPH1Up0HW57wgKf5ZJ+4El5w91YlSwa03SHE6T27Qnu0gEwXkix/vjv
 hqfEpTdh3X2FH0F4ZJjMdXGWHFwxVRziD4/jG0R+lL9oEYIf+S7lIhRovA2yiVb9Pq
 blp8HYXdvx7d+Pgqg0yNjy0VzHtMTqhMR7P8+9jxbaUZXR/G8nRHYKlj7MB3oohm3g
 cWOhwqSPbGtQw==
Subject: Re: [PATCH net v3 1/2] ice: restore DDP state during PFR recovery
From: netdev-bot+sashiko@kernel.org
To: aaron.ma@canonical.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 henry.w.tieman@intel.com, intel-wired-lan@lists.osuosl.org
Date: Fri, 04 Dec 2026 04:27:14 +0000
Message-ID: <179635843450.3146.2932853121277793586@kernel.org>
In-Reply-To: <20261203035320.187412-1-aaron.ma@canonical.com>
References: <20261203035320.187412-1-aaron.ma@canonical.com>
X-sashiko-severity: High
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 13 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 6 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] When PFR is promoted to CORER, UDP tunnel ports are never
  replayed.
- [High] Teardown still frees hw and netdev state before the service task
  is stopped, and the new PFR rebuild code uses that state.
- [Medium] The adapter-lifetime fix carries the wrong Fixes: tag.
- [Medium] Every PFR now re-runs DDP initialisation and can hard-fail the
  rebuild, which the commit message does not say.
- [Medium] The "restore DVM mode" branch in ice_reload_pkg_pfr() probably
  cannot restore device DVM.
- [Medium] If ice_reload_pkg_pfr() fails, ice_rebuild() leaves the
  driver's tunnel ports zeroed while the udp_tunnel_nic core still holds…
- [Medium] During a successful PFR, a tunnel delete can race with the
  window in which ports are zeroed.
- [Medium] ice_rebuild() checks vsi->netdev before taking rtnl but uses
  it after.
- [Low] The permanent commit body omits several behaviour changes outside
  PFR; they appear only in the v2->v3 notes below '---'.
- [Low] The failure log quoted in the commit message cannot come from the
  pre-patch PFR path that the message blames.
- [Low] Two kernel-doc blocks no longer match their functions.
- [Low] The new PFR path rewrites device-global default recipes without
  any firmware lock.
- [Low] On a PFR package-load error, the wait for the firmware-initiated
  reset is skipped.

--

ice: restore DDP state during PFR recovery

This patch adds a per-adapter rebuild_lock in ice_rebuild() that
serializes ice_clear_pf_cfg(), the DDP reload and the UDP tunnel replay.
On PFR, a new ice_reload_pkg_pfr() helper reloads the cached DDP package
and restores DVM mode and default recipes, and ice_rebuild() then replays
the UDP tunnel ports with udp_tunnel_nic_reset_ntf(). The patch also moves
ice_adapter_put() after ice_deinit_dev() in the ice_probe() unwind and in
ice_remove().

> During system suspend and resume, affected adapters lose firmware DDP,
> DVM, and UDP tunnel state, while PFR recovery only rebuilds software
> tables and runs concurrently across PFs of the same adapter:
>
>   ice 0000:04:00.0: Update pkg failed: err -5
>   ice 0000:04:00.0: package load failed, -12
>   ice 0000:04:00.0: Rebuild failed, unload and reload driver

[Severity: Low]
Could this log have come from the PFR path described here?

"Update pkg failed" and "package load failed" are ice_debug() prints from
the package download path and ice_init_pkg(). Before this patch,
ice_rebuild() only reached ice_init_pkg() for non-PFR resets:

	if (!ice_is_safe_mode(pf)) {
		/* reload the SW DB of filter tables */
		if (reset_type == ICE_RESET_PFR)
			ice_fill_blk_tbls(hw);
		else
			/* Reload DDP Package after CORER/GLOBR reset */
			ice_load_pkg(NULL, pf);
	}

So the log seems to come from a CORER/GLOBR/EMPR rebuild, or from an
earlier version of this patch. One example would be a resume PFR that was
promoted to CORER on a bonded PF. With this patch, a PFR failure would
print "failed to reload DDP package during PFR" instead.

> Serialize PF configuration clearing, package reload, and PFR UDP tunnel
> replay per adapter in ice_rebuild(). On PFR, reload the cached package
> without rescanning hints, restore DVM mode and default recipes, and
> reprogram offloaded UDP tunnel ports under rtnl_lock(). Release the
> adapter reference after stopping the service task in probe error unwind
> and driver removal, found by code inspection.

[Severity: Low]
This isn't a bug, but the commit message leaves out several changes that
go beyond PFR. They only appear in the v2->v3 notes below the --- line:

- ice_clear_pf_cfg() now runs before the DDP reload for every reset type,
  including CORER/GLOBR/EMPR. Before, ice_load_pkg() ran first.

- The hint-skip and tunnel port clear logic lives in the shared
  ice_init_pkg(), so CORER/GLOBR reloads through ice_load_pkg(NULL, pf)
  also take the new hw->seg == seg branch. It is not limited to PFR.

- ice_update_recipe_lkup_idx() now skips the Add Recipe write when the
  recipe already matches. This changes ice_set_dvm() on every package
  download, including at probe.

Could these be described in the commit message?

> Fixes: 462acf6aca85 ("ice: Enable DDP package download")

[Severity: Medium]
Is this the right Fixes: tag for the ice_adapter_put() reordering?

That part looks like a fix for 8a37f9e2ff40 ("ice: move ice_deinit_dev()
to the end of deinit paths"). That commit moved ice_service_task_stop() out
of the early part of ice_remove() and into ice_deinit_dev(), which runs
after ice_adapter_put(). The service task could then use pf->adapter after
the last PF had freed it.

Also, struct ice_adapter was only added by 0e2bddf9e5f9 in 2024. Stable
trees selected by 462acf6aca85 have no adapter to hold the new
rebuild_lock.

Should 8a37f9e2ff40 be referenced in a Fixes: tag here?

> diff --git a/drivers/net/ethernet/intel/ice/ice_ddp.c b/drivers/net/ethernet/intel/ice/ice_ddp.c
> index d50c555851fbd..bedb9362d4098 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ddp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ddp.c

[ ... ]

> @@ -2234,7 +2235,14 @@ enum ice_ddp_state ice_init_pkg(struct ice_hw *hw, u8 *buf, u32 len)
>  		return state;
>  
>  	/* initialize package hints and then download package */

[Severity: Low]
This isn't a bug, but this comment no longer matches the code. The
ice_init_pkg() kernel-doc ("Next, the function will cache any hints from
the package, followed by downloading the package itself") is also out of
date.

Both describe unconditional hint caching. Hints are now cached only when
hw->seg != seg. Otherwise the tunnel ports are zeroed, and neither comment
mentions that.

The ice_update_recipe_lkup_idx() kernel-doc ("Finally, use the add recipe
AQ to update the pre-existing recipe with the modifications") also doesn't
mention the new early return when the lookup index and mask already match.

> -	ice_init_pkg_hints(hw, seg);
> +	if (hw->seg != seg) {
> +		ice_init_pkg_hints(hw, seg);
> +	} else {
> +		mutex_lock(&hw->tnl_lock);
> +		for (i = 0; i < hw->tnl.count; i++)
> +			hw->tnl.tbl[i].port = 0;
> +		mutex_unlock(&hw->tnl_lock);
> +	}

[Severity: Medium]
Can a tunnel delete race with this window during a PFR that succeeds?

The ports are zeroed here under hw->tnl_lock only. At this point
ice_rebuild() holds adapter->rebuild_lock but not rtnl.

The udp_tunnel_nic core isn't resynced until much later. That only happens
after the download, the pkg info query, the table fill, the DVM restore and
the recipe read-back, when ice_rebuild() calls udp_tunnel_nic_reset_ntf()
under rtnl_lock().

If a VXLAN or Geneve device is removed in that window, the sync work takes
rtnl and utn->lock and calls:

udp_tunnel_nic_device_sync_work()
  ice_udp_tunnel_unset_port()
    ice_destroy_tunnel()
        if (WARN_ON(!hw->tnl.tbl[index].valid ||
                    hw->tnl.tbl[index].type != type ||
                    hw->tnl.tbl[index].port != port)) {

valid and type still match, but port is now 0. Wouldn't this WARN_ON fire
and the removal fail with -EIO?

>  	state = ice_download_pkg(hw, pkg, seg);

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 9644b25e79355..179516e4c419c 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -4296,6 +4296,49 @@ ice_load_pkg(const struct firmware *firmware, struct ice_pf *pf)
>  	set_bit(ICE_FLAG_ADV_FEATURES, pf->flags);
>  }
>  
> +static int ice_reload_pkg_pfr(struct ice_pf *pf)
> +{

[ ... ]

> +	dvm = ice_is_dvm_ena(hw);
> +	state = ice_init_pkg(hw, hw->pkg_copy, hw->pkg_size);
> +	if (!ice_is_init_pkg_successful(state)) {
> +		dev_err(dev, "failed to reload DDP package during PFR: %d\n",
> +			state);
> +		return -EIO;
> +	}

[Severity: Low]
If ice_init_pkg() returns ICE_DDP_PKG_LOAD_ERROR here, is the wait for the
firmware-initiated reset skipped? ice_log_pkg_init() is the only code that
handles that state:

	case ICE_DDP_PKG_LOAD_ERROR:
		dev_err(dev, "An error occurred on the device while loading the DDP package.  The device will be reset.\n");
		/* poll for reset to complete */
		if (ice_check_reset(hw))

Returning -EIO before that call sends ice_rebuild() straight to
err_init_ctrlq. ice_shutdown_all_ctrlq() then runs while the firmware reset
may still be in progress.

The CORER/GLOBR path through ice_load_pkg() still does the poll.

> +	ice_log_pkg_init(hw, state);
> +
> +	if (state != ICE_DDP_PKG_SUCCESS && dvm && !ice_is_dvm_ena(hw)) {
> +		err = ice_aq_set_port_params(hw->port_info, true, NULL);
> +		if (!err)
> +			ice_post_pkg_dwnld_vlan_mode_cfg(hw);
> +	}

[Severity: Medium]
Can this branch actually restore DVM on the device?

It only sends Set Port Params. After that,
ice_post_pkg_dwnld_vlan_mode_cfg()->ice_cache_vlan_mode() reads the device
mode again with Get VLAN Mode:

	hw->dvm_ena = ice_aq_is_dvm_ena(hw) ? true : false;

The existing DVM bring-up in ice_set_dvm() calls ice_aq_set_vlan_mode(),
ice_dvm_update_dflt_recipes(), ice_aq_set_port_params() and
ice_set_dvm_boost_entries(). It does this under the global config lock on
the PF that downloads the package. This path never sends Set VLAN Mode and
skips the boost entries.

If firmware reports SVM, won't the re-read still report SVM? The check
below would then return -EIO and the rebuild would fail, and the port
DOUBLE_VLAN_ENA write would stay in place.

ice_aq_is_dvm_ena() also returns false when the AQ command fails, so an AQ
error is treated the same as firmware being in SVM.

ice_rebuild() also calls ice_aq_set_port_params(pf->hw.port_info, dvm, NULL)
later, so the extra port params write here doesn't seem to add anything.

> +
> +	if (dvm && !ice_is_dvm_ena(hw)) {
> +		dev_err(dev, "failed to restore DVM mode during PFR\n");
> +		return -EIO;
> +	}

[Severity: Medium]
What happens to the tunnel state if this return, or another error return
in ice_reload_pkg_pfr(), is taken?

By then ice_init_pkg() has already zeroed hw->tnl.tbl[].port, but
ice_rebuild() skips udp_tunnel_nic_reset_ntf() because of its !err check.
The udp_tunnel_nic core still has these entries in use, while the driver
now has port 0 for them.

The "Rebuild failed, unload and reload driver" message tells the user to
unload the driver, which gives:

ice_unload()
  unregister_netdev()
    udp_tunnel_nic_unregister()
      udp_tunnel_nic_flush()
        __udp_tunnel_nic_device_sync()
          ice_udp_tunnel_unset_port()
            ice_destroy_tunnel()

Wouldn't the WARN_ON(hw->tnl.tbl[index].port != port) in
ice_destroy_tunnel() then fire once for each offloaded tunnel port?

> +
> +	/* PFR can lose DVM recipes after system suspend when the
> +	 * package itself remained loaded in firmware.
> +	 */
> +	if (state != ICE_DDP_PKG_SUCCESS && ice_is_dvm_ena(hw)) {
> +		err = ice_dvm_update_dflt_recipes(hw);

[Severity: Low]
Should this recipe update hold a firmware lock?

On this path ice_download_pkg() returned an already-loaded state because
the global config lock wasn't granted, so no firmware lock is held.
ice_dvm_update_dflt_recipes() does a Get Recipe / Add Recipe
read-modify-write through ice_update_recipe_lkup_idx().

Normally this runs from ice_set_dvm() under the global config lock. Also,
ice_add_sw_recipe() wraps ice_aq_add_recipe() in ice_acquire_change_lock().

adapter->rebuild_lock only covers PFs owned by this driver instance. A
function driven elsewhere, such as one passed through to a guest, could
write the same recipes at the same time.

> +		if (err) {
> +			dev_err(dev, "failed to restore default DVM recipes: %d\n",
> +				err);
> +			return err;
> +		}
> +	}

[ ... ]

> @@ -5292,11 +5335,13 @@ ice_probe(struct pci_dev *pdev, const struct pci_device_id __always_unused *ent)
>  unroll_dev_init:
>  	need_dev_deinit = true;
>  unroll_adapter:
> -	ice_adapter_put(pdev);
> -unroll_hw_init:
>  	ice_deinit_hw(hw);
>  	if (need_dev_deinit)
>  		ice_deinit_dev(pf);
> +	ice_adapter_put(pdev);
> +	return err;
> +unroll_hw_init:
> +	ice_deinit_hw(hw);
>  	return err;
>  }
>  
> @@ -5405,10 +5450,10 @@ static void ice_remove(struct pci_dev *pdev)
>  	ice_setup_mc_magic_wake(pf);
>  	ice_set_wake(pf);
>  
> -	ice_adapter_put(pdev);
>  	ice_deinit_hw(&pf->hw);
>  
>  	ice_deinit_dev(pf);
> +	ice_adapter_put(pdev);

[Severity: High]
This keeps pf->adapter alive until ice_deinit_dev() stops the service
task. Isn't the other state that the new PFR code uses still freed before
that point?

In ice_remove(), ice_unload()->ice_decfg_netdev() frees vsi->netdev. Then
ice_deinit_hw() calls ice_free_seg() (which frees pkg_copy),
ice_free_hw_tbls() and mutex_destroy(&hw->tnl_lock). All of this happens
before ice_deinit_dev()->ice_service_task_stop().

The new PFR path uses exactly these objects:

ice_rebuild()
  ice_reload_pkg_pfr()
    ice_init_pkg(hw, hw->pkg_copy, hw->pkg_size)
      mutex_lock(&hw->tnl_lock)
      ice_fill_blk_tbls()
  udp_tunnel_nic_reset_ntf(vsi->netdev)

ice_remove() only waits ICE_MAX_RESET_WAIT x 100ms for a reset in
progress. A reset can also start after that wait and before ice_deinit()
sets ICE_SERVICE_DIS and ICE_DOWN. ice_rebuild() only checks ICE_DOWN on
entry.

Can a rebuild that is already running then use pkg_copy, the HW tables or
the netdev after they are freed? The probe unroll_adapter path above has
the same ordering, with ice_deinit_hw() before ice_deinit_dev().

Running ice_deinit_hw() before the service task stop predates this patch.
However, the patch targets this window and adds new accesses inside it.
Would stopping the service task before teardown be a better fix?

>  	ice_aq_cancel_waiting_tasks(pf);
>  	set_bit(ICE_DOWN, pf->state);
>  }
> @@ -7684,21 +7729,28 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
>  		goto err_init_ctrlq;
>  	}
>  
> +	mutex_lock(&pf->adapter->rebuild_lock);
> +	err = ice_clear_pf_cfg(hw);
> +	if (err)
> +		dev_err(dev, "clear PF configuration failed %d\n", err);
> +
>  	/* if DDP was previously loaded successfully */
> -	if (!ice_is_safe_mode(pf)) {
> -		/* reload the SW DB of filter tables */
> -		if (reset_type == ICE_RESET_PFR)
> -			ice_fill_blk_tbls(hw);
> -		else
> +	if (!err && !ice_is_safe_mode(pf)) {
> +		if (reset_type == ICE_RESET_PFR) {
> +			err = ice_reload_pkg_pfr(pf);
> +			if (!err && vsi && vsi->netdev) {
> +				rtnl_lock();
> +				udp_tunnel_nic_reset_ntf(vsi->netdev);
> +				rtnl_unlock();
> +			}

[Severity: Medium]
Is vsi->netdev stable across rtnl_lock() here? It is checked before rtnl
is taken and read again afterwards.

ice_decfg_netdev() runs from ice_unload() without rtnl or rebuild_lock.
That covers ice_remove() and devlink DRIVER_REINIT:

	free_netdev(vsi->netdev);
	vsi->netdev = NULL;

ice_unload() calls unregister_netdev() first, and that holds rtnl. This
thread can therefore block in rtnl_lock() just as teardown is about to
free the netdev.

Once rtnl is released, couldn't udp_tunnel_nic_reset_ntf() get a NULL or
freed net_device? ice_devlink_reload_down() doesn't check for a reset in
progress either.

> +		} else {
>  			/* Reload DDP Package after CORER/GLOBR reset */
>  			ice_load_pkg(NULL, pf);
> +		}

[Severity: High]
Does the CORER/GLOBR/EMPR branch need the same UDP tunnel replay?

ice_load_pkg(NULL, pf) calls ice_init_pkg(hw, hw->pkg_copy, ...), where
hw->seg == seg, so the new else branch zeroes every hw->tnl.tbl[i].port.
The full re-download also drops the boost TCAM tunnel entries. Nothing
notifies the udp_tunnel_nic core, which still counts those ports as
offloaded.

This branch is also reached on resume. ice_resume() schedules a PFR, but
ice_do_reset() promotes it to CORER on a bonded PF:

	if (pf->lag && pf->lag->bonded && reset_type == ICE_RESET_PFR) {
		dev_dbg(dev, "PFR on a bonded interface, promoting to CORER\n");
		reset_type = ICE_RESET_CORER;
	}

In that case, isn't VXLAN/Geneve offload silently lost after resume? A
later tunnel delete or netdev unregister would then hit the
WARN_ON(hw->tnl.tbl[index].port != port) in ice_destroy_tunnel() and
return -EIO.

The global reset gap existed before this patch, because
ice_init_pkg_hints() memsets hw->tnl. But the commit message says this
patch restores the UDP tunnel state lost across suspend/resume. Should the
replay run after every package reload, not only for PFR?

>  	}
> -
> -	err = ice_clear_pf_cfg(hw);
> -	if (err) {
> -		dev_err(dev, "clear PF configuration failed %d\n", err);
> +	mutex_unlock(&pf->adapter->rebuild_lock);
> +	if (err)
>  		goto err_init_ctrlq;
> -	}

[Severity: Medium]
With this change, every PFR runs ice_reload_pkg_pfr() instead of the void
ice_fill_blk_tbls(). That includes TX timeout recovery, ethtool and
devlink resets and VF-driven resets, not only resume. It reruns
ice_init_pkg(), the VLAN mode query, the DVM recipe read-back and the
tunnel replay.

Any failure in those steps now jumps to err_init_ctrlq, which sets
ICE_RESET_FAILED and ICE_NEEDS_RESTART, so the driver has to be reloaded.
Possible failures include a transient AQ error reported as
ICE_DDP_PKG_ERR, a VLAN mode mismatch, or a recipe read or write error.
The CORER path falls back to Safe Mode instead.

Is it intended that a routine PFR, which used to recover the device, can
now leave it unusable until a driver reload? The commit message doesn't
mention this change in behaviour.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203035320.187412-1-aaron.ma%40canonical.com
